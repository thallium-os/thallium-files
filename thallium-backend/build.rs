fn main() {
	if std::env::var_os("CARGO_FEATURE_QT").is_none() {
		return;
	}

	let folder = "qml/icons";
	println!("cargo::rerun-if-changed={folder}");
	let mut resources: Vec<String> = std::fs::read_dir(folder)
		.expect("asset folder")
		.filter_map(Result::ok)
		.map(|entry| entry.path().to_string_lossy().into_owned())
		.filter(|path| path.ends_with(".svg"))
		.collect();
	resources.sort();

	cxx_qt_build::CxxQtBuilder::new_qml_module(
		cxx_qt_build::QmlModule::new("org.thallium.FileManager")
			.qml_file("qml/main.qml")
			.qml_file(cxx_qt_build::QmlFile::from("qml/Theme.qml").singleton(true))
			.qml_files([
				"qml/CrossRule.qml",
				"qml/Icon.qml",
				"qml/IconButton.qml",
				"qml/FileTile.qml",
				"qml/TextButton.qml",
				"qml/Sheet.qml",
				"qml/Check.qml",
				"qml/Chips.qml",
				"qml/SplitPane.qml",
				"qml/ColorField.qml",
				"qml/ChamferPanel.qml",
				"qml/CornerBrackets.qml",
				"qml/HudHeader.qml",
				"qml/SegmentBar.qml",
				"qml/TypeTag.qml",
				"qml/Kbd.qml",
				"qml/Tab.qml",
				"qml/StorageGauge.qml",
				"qml/CompositionCard.qml",
				"qml/TransfersCard.qml",
				"qml/DockAction.qml",
				"qml/HudChoice.qml",
			]),
	)
	.qrc_resources(resources)
	.files(["src/qt_bridge.rs"])
	.include_dir("cpp")
	.qt_module("DBus")
	.cpp_file("cpp/clipboard.cpp")
	.cpp_file("cpp/filemanager1.h")
	.cpp_file("cpp/filemanager1.cpp")
	.cpp_file("cpp/filechooser.h")
	.cpp_file("cpp/filechooser.cpp")
	.build();
}

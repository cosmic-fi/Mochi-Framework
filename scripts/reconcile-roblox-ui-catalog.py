import json
from pathlib import Path


root = Path(__file__).resolve().parents[1]
catalog = json.loads((root / "docs" / "roblox-ui-property-catalog.json").read_text())
snapshot = json.loads((root / "docs" / "roblox-ui-reflection-snapshot.json").read_text())

catalog_names = set(catalog["classes"])
snapshot_names = set(snapshot)

print("Snapshot-only classes:")
snapshot_classes = snapshot_names - catalog_names
helpers_or_layouts = set(catalog.get("helpers", {})) | set(catalog.get("layouts", {}))
known_helper_layout_names = {
    "UICorner", "UIStroke", "UIGradient", "UIShadow", "UIPadding",
    "UIAspectRatioConstraint", "UISizeConstraint", "UITextSizeConstraint",
    "UIFlexItem", "UIListLayout", "UIGridLayout", "UITableLayout", "UIPageLayout",
}
for name in sorted(snapshot_classes - helpers_or_layouts):
    if name not in known_helper_layout_names:
        print(f"  {name}")

print("\nSnapshot helper/layout objects absent from catalog:")
for name in sorted((snapshot_names & known_helper_layout_names) - helpers_or_layouts):
    print(f"  {name}")

print("\nCatalog-only classes:")
for name in sorted(catalog_names - snapshot_names):
    print(f"  {name}")

print("\nSnapshot properties absent from catalog class rows:")
for name in sorted(catalog_names & snapshot_names):
    def catalog_properties(class_name):
        result = set()
        definition = catalog["classes"].get(class_name, {})
        result.update(prop["name"] for prop in definition.get("properties", []))
        for parent in definition.get("inherits", []):
            if parent in catalog["classes"]:
                result.update(catalog_properties(parent))
        return result

    reflected = {
        item["name"]
        for item in snapshot[name].get("properties", {}).values()
        if isinstance(item, dict) and item.get("serialized") == "true"
    }
    cataloged = catalog_properties(name)
    missing = sorted(reflected - cataloged)
    instance_properties = {
        "Parent", "Name", "Archivable", "ClassName", "className", "Capabilities",
        "IsInSandbox", "Sandboxed", "PredictionMode", "numExpectedDirectChildren",
        "archivable",
    }
    missing = [prop for prop in missing if prop not in instance_properties]
    if missing:
        print(f"  {name}: {', '.join(missing)}")

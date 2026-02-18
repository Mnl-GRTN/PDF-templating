import argparse
import json
import subprocess
from pathlib import Path
import importlib.util
import sys

def load_data(data_path):
    if not data_path:
        return {}
    with open(data_path, 'r', encoding='utf-8') as f:
        return json.load(f)

def render_template(template_name, data, output_file):
    template_dir = Path("templates") / template_name
    main_file = template_dir / "main.typ"
    
    if not main_file.exists():
        raise FileNotFoundError(f"Template not found: {main_file}")

    # Create output directory if it doesn't exist
    output_path = Path(output_file)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    
    # Pass data to Typst via a temporary JSON file
    temp_data_file = Path("typst_data.json")
    with open(temp_data_file, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2)

    # Hook System: Check for hooks.py in the template directory to render charts
    hooks_file = template_dir / "hooks.py"
    if hooks_file.exists():
        print(f"Found hooks file: {hooks_file}")
        
        spec = importlib.util.spec_from_file_location("hooks", hooks_file) # Find the hook file and import it as a module
        hooks_module = importlib.util.module_from_spec(spec) # Create a module from the spec
        sys.modules["hooks"] = hooks_module # Add the module to sys.modules
        spec.loader.exec_module(hooks_module) # Execute the module
        
        if hasattr(hooks_module, "pre_render"):
            print("Executing pre_render hook...")
            # We pass the data and the template directory so the hook can save files there.
            hooks_module.pre_render(data, template_dir)

    try:
        # Construct Typst command
        cmd = [
            "typst", 
            "compile", 
            str(main_file), 
            str(output_path),
            "--root", "."
        ]
        
        print(f"Running command: {' '.join(cmd)}")
        result = subprocess.run(cmd, capture_output=True, text=True)
        
        if result.returncode != 0:
            print("Typst compilation failed:")
            print(result.stderr)
        else:
            print(f"Successfully generated {output_path}")

    finally:
        # Clean up temp data file
        if temp_data_file.exists():
            temp_data_file.unlink()

def main():
    parser = argparse.ArgumentParser(description="Render Typst templates with Python.")
    subparsers = parser.add_subparsers(dest="command", required=True)

    # Render command
    render_parser = subparsers.add_parser("render", help="Render a template to PDF")
    render_parser.add_argument("--template", required=True, help="Name of the template folder")
    render_parser.add_argument("--data", help="Path to JSON data file")
    render_parser.add_argument("--output", required=True, help="Output PDF file path")

    args = parser.parse_args()

    if args.command == "render":
        data = load_data(args.data)
        render_template(args.template, data, args.output)

if __name__ == "__main__":
    main()

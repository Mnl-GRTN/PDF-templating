# PDF with templating engine (Python + Typst)

This project allows you to generate PDF documents from Typst templates using a Python CLI. It is designed to be run via Docker for easy setup, or locally if you have Typst and Python installed.

## Prerequisites

- **Docker** (Recommended)
- OR **Python 3.11+** and **Typst CLI** (installed and in PATH)

## Project Structure

- `src/main.py`: The CLI entry point.
- `templates/`: Contains Typst templates.
  - `soc_course/`: A sample template for an IT Services/SOC course.
- `Dockerfile`: Configuration for building the container.

## usage

### 1. Build the Docker Image

```bash
docker build -t pdf-templating .
```

### 2. Run the Renderer

To render the `soc_course` template with the provided `test_data.json`:

**Using Docker (Linux/Mac/Windows PowerShell):**

**Example 1: SOC Course Certificate**
```bash
docker run --rm -v "${PWD}:/app" pdf-templating python src/main.py render --template soc_course --data test_data.json --output output/course_certificate.pdf
```

**Example 2: Customer Monthly Report (with Charts)**
```bash
docker run --rm -v "${PWD}:/app" pdf-templating python src/main.py render --template customer_report --data report_data.json --output output/customer_report.pdf
```
*(On Windows Command Prompt, replace `${PWD}` with `%cd%`)*

### 3. CLI Arguments

- `render`: The main command.
- `--template`: The folder name of the template (inside `templates/`).
- `--data`: Path to a JSON file containing the data for the template.
- `--output`: Path where the resulting PDF should be saved.

## Adding New Templates

1. Create a new folder in `templates/`.
2. Create `main.typ` inside that folder.
3. Use `#let data = json("/typst_data.json")` in your Typst file to access the data passed via CLI.

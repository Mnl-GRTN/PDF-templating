from pathlib import Path
import plotly.graph_objects as go
import pandas as pd

def pre_render(data, template_dir):
    """
    Generates charts based on the provided data.
    """
    assets_dir = template_dir / "assets"
    assets_dir.mkdir(exist_ok=True)
    
    # 1. Bar Chart: Threats Blocked
    if "threats" in data:
        threats_data = data["threats"]
        months = [item["month"] for item in threats_data]
        counts = [item["count"] for item in threats_data]
        
        fig = go.Figure(data=[go.Bar(x=months, y=counts, marker_color='#2E86C1')])
        fig.update_layout(
            title="Threats Blocked over Time",
            xaxis_title="Month",
            yaxis_title="Count",
            template="plotly_white"
        )
        fig.write_image(str(assets_dir / "threats_chart.svg"))
        print(f"Generated {assets_dir / 'threats_chart.svg'}")

    # 2. Pie Chart: Attack Vectors
    if "vectors" in data:
        vectors_data = data["vectors"]
        labels = [item["name"] for item in vectors_data]
        values = [item["percentage"] for item in vectors_data]
        
        fig = go.Figure(data=[go.Pie(labels=labels, values=values, hole=.3)])
        fig.update_layout(
            title="Attack Vector Distribution",
            template="plotly_white"
        )
        fig.write_image(str(assets_dir / "vectors_chart.svg"))
        print(f"Generated {assets_dir / 'vectors_chart.svg'}")

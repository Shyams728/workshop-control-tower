"""
Chart Builder for Workshop Control Tower
Provides Plotly chart templates for dashboards
"""

import plotly.express as px
import plotly.graph_objects as go
from plotly.subplots import make_subplots
import pandas as pd
from typing import List, Dict, Any, Optional
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))
from config.settings import COLORS, STATUS_COLORS, PRIORITY_COLORS, STATE_COLORS


class ChartBuilder:
    """Creates Plotly charts for Workshop Control Tower dashboards"""
    
    def __init__(self):
        """Initialize chart builder with default theme"""
        self.template = 'plotly_white'
        self.font_family = 'Arial, sans-serif'
    
    # ========== KPI Cards ==========
    
    def create_kpi_card(self, value: Any, title: str, delta: float = None, 
                        delta_color: str = 'normal', prefix: str = '', 
                        suffix: str = '') -> go.Figure:
        """Create a KPI indicator card"""
        fig = go.Figure()
        
        fig.add_trace(go.Indicator(
            mode="number+delta" if delta else "number",
            value=value,
            title={'text': title, 'font': {'size': 16}},
            delta={'reference': value - delta, 'relative': False, 
                   'increasing': {'color': '#4CAF50' if delta_color == 'normal' else '#F44336'},
                   'decreasing': {'color': '#F44336' if delta_color == 'normal' else '#4CAF50'}} if delta else None,
            number={'prefix': prefix, 'suffix': suffix, 'font': {'size': 32}}
        ))
        
        fig.update_layout(
            height=150,
            margin=dict(l=20, r=20, t=50, b=20),
            paper_bgcolor='rgba(0,0,0,0)',
            plot_bgcolor='rgba(0,0,0,0)'
        )
        
        return fig
    
    # ========== Waterfall Chart ==========
    
    def create_waterfall(self, categories: List[str], values: List[float], 
                         title: str = 'Cost Waterfall') -> go.Figure:
        """Create a waterfall chart for cost analysis"""
        measure = ['relative'] * (len(values) - 1) + ['total']
        
        fig = go.Figure(go.Waterfall(
            name="Cost",
            orientation="v",
            measure=measure,
            x=categories,
            y=values,
            connector={"line": {"color": "rgb(63, 63, 63)", "dash": "dot", "width": 1}},
            increasing={"marker": {"color": "#4CAF50"}},
            decreasing={"marker": {"color": "#F44336"}},
            totals={"marker": {"color": COLORS['primary']}},
            textposition="outside",
            text=[f"${abs(v):,.0f}" for v in values]
        ))
        
        fig.update_layout(
            title=title,
            showlegend=False,
            template=self.template,
            height=400,
            margin=dict(l=50, r=50, t=80, b=50)
        )
        
        return fig
    
    # ========== Line Charts ==========
    
    def create_line_chart(self, df: pd.DataFrame, x: str, y: str, 
                          title: str = '', color: str = None,
                          target_line: float = None) -> go.Figure:
        """Create a simple line chart"""
        fig = px.line(df, x=x, y=y, title=title,
                      color_discrete_sequence=[color or COLORS['primary']])
        
        if target_line:
            fig.add_hline(y=target_line, line_dash="dash", 
                         line_color=COLORS['danger'],
                         annotation_text=f"Target: {target_line}")
        
        fig.update_layout(
            template=self.template,
            height=350,
            margin=dict(l=50, r=50, t=80, b=50),
            hovermode='x unified'
        )
        
        fig.update_traces(mode='lines+markers')
        
        return fig
    
    def create_multi_line_chart(self, df: pd.DataFrame, x: str, y_columns: List[str],
                                title: str = '', colors: List[str] = None) -> go.Figure:
        """Create a multi-line chart"""
        fig = go.Figure()
        
        colors = colors or [COLORS['primary'], COLORS['success'], COLORS['warning']]
        
        for i, col in enumerate(y_columns):
            fig.add_trace(go.Scatter(
                x=df[x], y=df[col],
                mode='lines+markers',
                name=col.replace('_', ' ').title(),
                line=dict(color=colors[i % len(colors)], width=2)
            ))
        
        fig.update_layout(
            title=title,
            template=self.template,
            height=350,
            margin=dict(l=50, r=50, t=80, b=50),
            hovermode='x unified',
            legend=dict(orientation='h', yanchor='bottom', y=1.02, xanchor='right', x=1)
        )
        
        return fig
    
    # ========== Bar Charts ==========
    
    def create_bar_chart(self, df: pd.DataFrame, x: str, y: str, 
                         title: str = '', color: str = None,
                         orientation: str = 'v') -> go.Figure:
        """Create a bar chart"""
        if orientation == 'h':
            fig = px.bar(df, y=x, x=y, title=title, orientation='h',
                        color_discrete_sequence=[color or COLORS['primary']])
        else:
            fig = px.bar(df, x=x, y=y, title=title,
                        color_discrete_sequence=[color or COLORS['primary']])
        
        fig.update_layout(
            template=self.template,
            height=400,
            margin=dict(l=50, r=50, t=80, b=50)
        )
        
        return fig
    
    def create_clustered_bar(self, df: pd.DataFrame, x: str, y_columns: List[str],
                             title: str = '', colors: List[str] = None) -> go.Figure:
        """Create a clustered bar chart"""
        fig = go.Figure()
        
        colors = colors or [COLORS['primary'], COLORS['success'], COLORS['warning']]
        
        for i, col in enumerate(y_columns):
            fig.add_trace(go.Bar(
                x=df[x], y=df[col],
                name=col.replace('_', ' ').title(),
                marker_color=colors[i % len(colors)]
            ))
        
        fig.update_layout(
            title=title,
            barmode='group',
            template=self.template,
            height=400,
            margin=dict(l=50, r=50, t=80, b=50),
            legend=dict(orientation='h', yanchor='bottom', y=1.02, xanchor='right', x=1)
        )
        
        return fig
    
    # ========== Pareto Chart ==========
    
    def create_pareto(self, df: pd.DataFrame, category: str, value: str,
                      title: str = 'Pareto Analysis') -> go.Figure:
        """Create a Pareto chart (bar + cumulative line)"""
        df_sorted = df.sort_values(value, ascending=False).head(10)
        df_sorted['cumulative_pct'] = df_sorted[value].cumsum() / df_sorted[value].sum() * 100
        
        fig = make_subplots(specs=[[{"secondary_y": True}]])
        
        # Bars
        fig.add_trace(
            go.Bar(x=df_sorted[category], y=df_sorted[value], 
                   name='Count', marker_color=COLORS['primary']),
            secondary_y=False
        )
        
        # Cumulative line
        fig.add_trace(
            go.Scatter(x=df_sorted[category], y=df_sorted['cumulative_pct'],
                      mode='lines+markers', name='Cumulative %',
                      line=dict(color=COLORS['danger'], width=2)),
            secondary_y=True
        )
        
        # 80% reference line
        fig.add_hline(y=80, line_dash="dash", line_color="gray",
                     annotation_text="80%", secondary_y=True)
        
        fig.update_layout(
            title=title,
            template=self.template,
            height=400,
            margin=dict(l=50, r=50, t=80, b=100),
            legend=dict(orientation='h', yanchor='bottom', y=1.02, xanchor='right', x=1)
        )
        
        fig.update_yaxes(title_text="Count", secondary_y=False)
        fig.update_yaxes(title_text="Cumulative %", secondary_y=True, range=[0, 105])
        
        return fig
    
    # ========== Pie/Donut Charts ==========
    
    def create_pie_chart(self, df: pd.DataFrame, names: str, values: str,
                         title: str = '', hole: float = 0.4) -> go.Figure:
        """Create a pie or donut chart"""
        fig = px.pie(df, names=names, values=values, title=title, hole=hole)
        
        fig.update_traces(textposition='inside', textinfo='percent+label')
        
        fig.update_layout(
            template=self.template,
            height=400,
            margin=dict(l=50, r=50, t=80, b=50)
        )
        
        return fig
    
    # ========== Gauge Charts ==========
    
    def create_gauge(self, value: float, title: str = '', 
                     max_value: float = 100, target: float = None,
                     thresholds: Dict[str, float] = None) -> go.Figure:
        """Create a gauge chart"""
        thresholds = thresholds or {'low': 85, 'medium': 95}
        
        fig = go.Figure(go.Indicator(
            mode="gauge+number",
            value=value,
            title={'text': title, 'font': {'size': 16}},
            number={'suffix': '%', 'font': {'size': 24}},
            gauge={
                'axis': {'range': [0, max_value], 'tickwidth': 1},
                'bar': {'color': COLORS['primary']},
                'bgcolor': "white",
                'borderwidth': 2,
                'bordercolor': "gray",
                'steps': [
                    {'range': [0, thresholds['low']], 'color': '#C8E6C9'},
                    {'range': [thresholds['low'], thresholds['medium']], 'color': '#FFE082'},
                    {'range': [thresholds['medium'], max_value], 'color': '#FFCDD2'}
                ],
                'threshold': {
                    'line': {'color': "red", 'width': 4},
                    'thickness': 0.75,
                    'value': target or thresholds['low']
                }
            }
        ))
        
        fig.update_layout(
            height=200,
            margin=dict(l=30, r=30, t=50, b=20),
            paper_bgcolor='rgba(0,0,0,0)'
        )
        
        return fig
    
    # ========== Scatter Plots ==========
    
    def create_scatter(self, df: pd.DataFrame, x: str, y: str, 
                       color: str = None, size: str = None,
                       title: str = '') -> go.Figure:
        """Create a scatter plot"""
        fig = px.scatter(df, x=x, y=y, color=color, size=size, title=title,
                        hover_data=df.columns)
        
        fig.update_layout(
            template=self.template,
            height=400,
            margin=dict(l=50, r=50, t=80, b=50)
        )
        
        return fig
    
    # ========== Heatmap ==========
    
    def create_heatmap(self, df: pd.DataFrame, x: str, y: str, z: str,
                       title: str = '', color_scale: str = 'RdYlGn') -> go.Figure:
        """Create a heatmap"""
        pivot = df.pivot_table(values=z, index=y, columns=x, aggfunc='sum', fill_value=0)
        
        fig = go.Figure(data=go.Heatmap(
            z=pivot.values,
            x=pivot.columns.tolist(),
            y=pivot.index.tolist(),
            colorscale=color_scale,
            text=pivot.values,
            texttemplate='%{text:.0f}',
            textfont={"size": 12},
            hoverongaps=False
        ))
        
        fig.update_layout(
            title=title,
            template=self.template,
            height=400,
            margin=dict(l=100, r=50, t=80, b=50)
        )
        
        return fig
    
    # ========== Sankey Diagram ==========
    
    def create_sankey(self, df: pd.DataFrame, source: str, target: str, 
                      value: str, title: str = 'State Flow') -> go.Figure:
        """Create a Sankey diagram for state flow"""
        # Get unique nodes
        all_nodes = pd.concat([df[source], df[target]]).unique()
        node_indices = {node: i for i, node in enumerate(all_nodes)}
        
        # Create link data
        source_indices = df[source].map(node_indices).tolist()
        target_indices = df[target].map(node_indices).tolist()
        values = df[value].tolist()
        
        # Node colors
        node_colors = [STATE_COLORS.get(node, COLORS['primary']) for node in all_nodes]
        
        fig = go.Figure(data=[go.Sankey(
            node=dict(
                pad=15,
                thickness=20,
                line=dict(color="black", width=0.5),
                label=list(all_nodes),
                color=node_colors
            ),
            link=dict(
                source=source_indices,
                target=target_indices,
                value=values,
                color=['rgba(0, 102, 204, 0.4)'] * len(values)
            )
        )])
        
        fig.update_layout(
            title=title,
            font_size=12,
            height=500,
            margin=dict(l=50, r=50, t=80, b=50)
        )
        
        return fig
    
    # ========== Table ==========
    
    def create_styled_table(self, df: pd.DataFrame, title: str = '') -> go.Figure:
        """Create a styled table"""
        fig = go.Figure(data=[go.Table(
            header=dict(
                values=list(df.columns),
                fill_color=COLORS['primary'],
                font=dict(color='white', size=12),
                align='left',
                height=35
            ),
            cells=dict(
                values=[df[col].tolist() for col in df.columns],
                fill_color=[['white', '#f8f9fa'] * (len(df) // 2 + 1)][:len(df)],
                align='left',
                height=30,
                font=dict(size=11)
            )
        )])
        
        height = min(50 + len(df) * 35, 500)
        
        fig.update_layout(
            title=title,
            height=height,
            margin=dict(l=20, r=20, t=60, b=20)
        )
        
        return fig

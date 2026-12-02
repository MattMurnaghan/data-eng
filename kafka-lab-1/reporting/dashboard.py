import polars as pl
import streamlit as st

page = st.navigation(
    [
        st.Page("app_pages/bet_lookup.py", title="Bet lookup", icon=":material/search:"),
        st.Page("app_pages/submit_event.py", title="Submit event", icon=":material/add_circle:")
    ],
    position="top"
)
page.run()

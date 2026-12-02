import polars as pl
import streamlit as st

st.title('Bet lookup')

st.write("Testing dataframe in polars using st write")
st.write(pl.DataFrame({
    'first column': [1,2,3,4],
    'second column': [10,20,30,40]
}))

import streamlit as st
import pandas as pd
import numpy as np
import joblib
from pathlib import Path

st.set_page_config(
    page_title="CREDITIQ | Risk Simulator",
    page_icon="📊",
    layout="wide"
)

PROJECT_DIR = Path(__file__).resolve().parents[1]

@st.cache_resource
def load_model():
    return joblib.load(
        PROJECT_DIR / "10_Trained_Model" / "creditiq_model.pkl"
    )

bundle = load_model()
model = bundle["model"]
threshold = bundle["threshold"]
features = bundle["features"]

st.title("CREDITIQ")
st.subheader("Interactive Credit Risk Simulator")

st.caption(
    "Credit Risk Intelligence & Portfolio Decision Support"
)

st.divider()

col1, col2, col3 = st.columns(3)

col1.metric("Primary Model", "Logistic Regression")
col2.metric("Risk Threshold", f"{threshold:.0%}")
col3.metric("Model Features", len(features))

st.success("Credit risk model loaded successfully.")

st.info(
    "Educational simulation only. "
    "Not intended for actual lending decisions."
)


st.divider()
st.header("Borrower Financial Profile")

c1, c2, c3 = st.columns(3)

with c1:
    loan_amnt = st.number_input(
        "Loan Amount (USD)",
        1000, 35000, 15000, step=500
    )

    annual_inc = st.number_input(
        "Annual Income (USD)",
        min_value=1000,
        value=60000,
        step=1000
    )

    dti = st.slider(
        "Debt-to-Income Ratio (%)",
        0.0, 40.0, 20.0
    )

with c2:
    fico_score = st.slider(
        "FICO Credit Score",
        660, 850, 700
    )

    revol_util = st.slider(
        "Revolving Credit Utilization (%)",
        0.0, 100.0, 40.0
    )

    credit_history_years = st.slider(
        "Credit History (Years)",
        1, 50, 10
    )

with c3:
    st.metric("Loan Term", "36 Months")

    lgd = st.slider(
        "Assumed LGD (%)",
        0, 100, 45
    )

    st.metric(
        "Loan-to-Income Ratio",
        f"{loan_amnt / annual_inc:.2%}"
    )

st.subheader("Additional Credit Information")

c4, c5 = st.columns(2)

with c4:
    delinq_2yrs = st.number_input(
        "Delinquencies in Last 2 Years",
        0, 30, 0
    )

    inq_last_6mths = st.number_input(
        "Credit Inquiries in Last 6 Months",
        0, 20, 1
    )

    open_acc = st.number_input(
        "Open Credit Accounts",
        0, 100, 8
    )

    pub_rec = st.number_input(
        "Public Derogatory Records",
        0, 30, 0
    )

with c5:
    total_acc = st.number_input(
        "Total Credit Accounts",
        1, 150, 20
    )

    st.caption(
        "Loan term is fixed at 36 months "
        "to match the model's training population."
    )

st.divider()
st.subheader("Borrower Background")

encoder = (
    model.named_steps["preprocessor"]
    .named_transformers_["categorical"]
    .named_steps["encoder"]
)

categorical_fields = [
    "emp_length",
    "home_ownership",
    "verification_status",
    "purpose",
    "application_type"
]

category_options = dict(
    zip(categorical_fields, encoder.categories_)
)

c6, c7, c8 = st.columns(3)

with c6:
    emp_length = st.selectbox(
        "Employment Length",
        category_options["emp_length"]
    )

    home_ownership = st.selectbox(
        "Home Ownership",
        category_options["home_ownership"]
    )

with c7:
    verification_status = st.selectbox(
        "Income Verification Status",
        category_options["verification_status"]
    )

    purpose = st.selectbox(
        "Loan Purpose",
        category_options["purpose"]
    )

with c8:
    application_type = st.selectbox(
        "Application Type",
        category_options["application_type"]
    )

st.divider()

if st.button(
    "Analyze Credit Risk",
    type="primary",
    use_container_width=True
):

    if open_acc > total_acc:
        st.error(
            "Open accounts cannot exceed total accounts."
        )
        st.stop()

    borrower_data = {
        "loan_amnt": loan_amnt,
        "annual_inc": annual_inc,
        "dti": dti,
        "fico_score": fico_score,
        "term_months": 36,
        "delinq_2yrs": delinq_2yrs,
        "inq_last_6mths": inq_last_6mths,
        "open_acc": open_acc,
        "pub_rec": pub_rec,
        "revol_util": revol_util,
        "total_acc": total_acc,
        "loan_to_income_pct":
            loan_amnt / annual_inc * 100,
        "credit_history_months":
            credit_history_years * 12,
        "emp_length": emp_length,
        "home_ownership": home_ownership,
        "verification_status": verification_status,
        "purpose": purpose,
        "application_type": application_type
    }

    borrower_df = pd.DataFrame(
        [borrower_data]
    )[features]

    pd_score = float(
        model.predict_proba(borrower_df)[0][1]
    )

    expected_loss = (
        loan_amnt * pd_score * (lgd / 100)
    )

    if pd_score <= 0.10:
        risk_category = "Low"
    elif pd_score <= 0.20:
        risk_category = "Moderate"
    elif pd_score <= 0.35:
        risk_category = "High"
    else:
        risk_category = "Very High"

    st.header("Credit Risk Assessment")

    r1, r2, r3 = st.columns(3)

    r1.metric(
        "Estimated Charge-off Probability",
        f"{pd_score:.2%}"
    )

    r2.metric(
        "Risk Category",
        risk_category
    )

    r3.metric(
        "Simulated Expected Loss",
        f"${expected_loss:,.2f}"
    )

    st.progress(pd_score)

    if pd_score >= threshold:
        st.warning(
            "Above the model's analytical risk threshold."
        )
    else:
        st.success(
            "Below the model's analytical risk threshold."
        )

    st.caption(
        "Model trained on historical US accepted "
        "36-month loans. Predictions are estimates, "
        "not loan approval recommendations."
    )


    st.divider()
    st.header("Economic Stress Simulation")

    scenarios = {
        "Baseline": (1.00, lgd / 100),
        "Mild Recession": (1.25, max(lgd / 100, 0.50)),
        "Severe Recession": (1.75, max(lgd / 100, 0.60)),
        "Extreme Stress": (2.50, max(lgd / 100, 0.75))
    }

    scenario_results = []

    for name, (multiplier, scenario_lgd) in scenarios.items():

        stressed_pd = min(pd_score * multiplier, 1.0)

        stressed_loss = (
            loan_amnt *
            stressed_pd *
            scenario_lgd
        )

        scenario_results.append({
            "Scenario": name,
            "Estimated PD (%)": stressed_pd * 100,
            "LGD (%)": scenario_lgd * 100,
            "Expected Loss (USD)": stressed_loss,
            "Additional Loss (USD)":
                stressed_loss - expected_loss
        })

    scenario_df = pd.DataFrame(scenario_results)

    st.dataframe(
        scenario_df.round(2),
        use_container_width=True,
        hide_index=True
    )

    import plotly.express as px

    fig = px.bar(
        scenario_df,
        x="Scenario",
        y="Expected Loss (USD)",
        color="Scenario",
        text_auto=".2f",
        category_orders={
            "Scenario": list(scenarios.keys())
        },
        color_discrete_map={
            "Baseline": "#2DD4BF",
            "Mild Recession": "#EAB308",
            "Severe Recession": "#FB923C",
            "Extreme Stress": "#F87171"
        }
    )

    fig.update_layout(
        template="plotly_dark",
        paper_bgcolor="#0C1423",
        plot_bgcolor="#172335",
        showlegend=False,
        title="Expected Loss Across Economic Scenarios",
        xaxis_title="Economic Scenario",
        yaxis_title="Estimated Loss (USD)",
        yaxis_rangemode="tozero",
        height=450
    )

    fig.update_traces(
        textposition="outside",
        cliponaxis=False
    )

    st.plotly_chart(
        fig,
        use_container_width=True
    )
    st.caption(
        "Scenario multipliers and LGD rates are "
        "illustrative assumptions, not economic forecasts."
    )
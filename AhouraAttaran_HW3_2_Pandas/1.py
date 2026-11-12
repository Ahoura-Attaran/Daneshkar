import pandas as pd 

states = pd.DataFrame({
    "area": [423967, 695662, 141297, 170312, 149995],
    "pop": [38332521, 26448193, 19651127, 19552860, 12882135]
}, index=["CA", "TX", "NY", "FL", "IL"])

states['Density'] = states['pop'] / states['area']

# print(states)
new_states = states[states['Density'] > 100]
# print(new_states)
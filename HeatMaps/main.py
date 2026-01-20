import pandas as pd
import folium
from folium.plugins import HeatMap


def maps(data, type_name):
    # Create a base map
    base_map = folium.Map(location=[data['latitude'].mean(), data['longitude'].mean()], zoom_start=10)
    # Prepare data for heatmap
    heat_data = [[row['latitude'], row['longitude']] for index, row in members.iterrows()]
    # Add heatmap layer
    HeatMap(heat_data).add_to(base_map)
    # Save to an HTML file
    html = type_name + '_heatmap.html'
    base_map.save(html)


# Press the green button in the gutter to run the script.
if __name__ == '__main__':
    # Loading data from a CSV file or creating DataFrame
    '''members = pd.read_csv('../DataSets/GPS_members.csv')
    casuals = pd.read_csv('../DataSets/GPS_casuals.csv')
    maps(casuals, 'Casuals')
    maps(members, 'Members')'''
    members = pd.read_csv('../DataSets/MembersOnly.csv')
    casuals = pd.read_csv('../DataSets/CasualsOnly.csv')
    maps(members, 'MembersOnly')
    maps(casuals, 'CasualsOnly')

# See PyCharm help at https://www.jetbrains.com/help/pycharm/

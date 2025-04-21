-- Create Date Dimension
DROP TABLE  IF EXISTS fact_ride;
DROP TABLE IF EXISTS  dim_time;
DROP TABLE  IF EXISTS dim_user;
DROP TABLE IF EXISTS dim_weather;
DROP  TABLE IF EXISTS dim_station;
DROP TABLE IF EXISTS dim_vehicle;

-- DIM_TIME (Date dimension)
CREATE TABLE dim_time (
    time_SK SERIAL CONSTRAINT pk_date_dim PRIMARY KEY,
    date DATE NOT NULL,
    year INT,
    month INT,
    day INT,
    day_of_week VARCHAR(10),
    public_holiday BOOLEAN,
    special_event VARCHAR(255)
);

-- Create User Dimension
CREATE TABLE dim_user (
    user_SK SERIAL CONSTRAINT pk_user_dim PRIMARY KEY,
    user_id INT, -- Business key
    age_group VARCHAR(50),
    subscription_type VARCHAR(50),
    street VARCHAR(255),
    zipcode VARCHAR(20),
    city VARCHAR(100),
    start_date TIMESTAMP NOT NULL,
    end_date TIMESTAMP,
    is_current BOOLEAN DEFAULT TRUE
);

-- Create Weather Dimension
CREATE TABLE dim_weather (
    weather_SK SERIAL CONSTRAINT pk_weather_dim PRIMARY KEY,
    weather_type VARCHAR(50), -- Pleasant, Unpleasant, Neutral, Unknown
    temperature NUMERIC(5,2),
    wind_speed NUMERIC(5,2)
);

-- Create Lock Dimension
CREATE TABLE dim_station (
    station_SK SERIAL CONSTRAINT pk_station_dim PRIMARY KEY,
    station_nr INT,
    street VARCHAR(255),
    city VARCHAR(100),
    zipcode VARCHAR(20),
    total_spaces INT
);

--Create Vehicle Dimesnion
CREATE TABLE dim_vehicle (
    vehicle_SK SERIAL CONSTRAINT  pk_vehicle_dim PRIMARY KEY,
    vehicle_type VARCHAR(50)
);

-- Create Fact Table: Rides
CREATE TABLE fact_ride (
    ride_SK SERIAL CONSTRAINT pk_rides_fact PRIMARY KEY,
    ride_id INT, -- Business key from source
    user_SK INT,
    time_SK INT,
    vehicle_SK INT,
    weather_SK INT,
    start_station_SK INT,
    end_station_SK INT,
    ride_distance FLOAT NOT NULL CONSTRAINT ch_ride_distance CHECK(ride_distance>=0),
    ride_duration FLOAT NOT NULL CONSTRAINT ch_ride_duration CHECK(ride_duration>=0),


    FOREIGN KEY (user_SK) REFERENCES dim_user(user_SK),
    FOREIGN KEY (time_SK) REFERENCES dim_time(time_SK),
    FOREIGN KEY (vehicle_SK) REFERENCES dim_vehicle(vehicle_SK),
    FOREIGN KEY (weather_SK) REFERENCES dim_weather(weather_SK),
    FOREIGN KEY (start_station_SK) REFERENCES dim_station(station_SK),
    FOREIGN KEY (end_station_SK) REFERENCES dim_station(station_SK)
);

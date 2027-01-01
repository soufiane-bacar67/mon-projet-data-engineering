FROM apache/airflow:3.3.0-python3.12

WORKDIR /app 

COPY requirements.txt .

# installation direct airflow et les requirement directment
# mieux vaut eviter de les séparer
RUN pip install "apache_airflow==3.3.0"  -r requirements.txt

#installation de dbt avec version 2.0.20
RUN curl -fsSL https://public.cdn.getdbt.com/fs/install/install.sh | sh -s -- --version 2.0.20 

COPY --chown=airflow:0 . .


# pourquoi copy . . est un mauvais chose pour ce dockerfile ? juste parce que copy . . apporte le dossier à root 
# dans ce cas airflow peut lire mais pas ecrire , c'est pour ça 
# on doit faire copy --chown=airflow:0 . . 
# grace à ça on apporte ce dossier à airflow
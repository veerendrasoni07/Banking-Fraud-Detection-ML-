from fastapi import FastAPI 
from pydantic import BaseModel
from fastapi import Request
import pandas as pd
import joblib


model = joblib.load('fraud_detection_pipeline.pkl')

class Transaction(BaseModel):
    type:str
    amount:float
    oldbalanceOrg:float
    newbalanceOrig:float
    oldbalanceDest:float
    newbalanceDest:float

app = FastAPI()

@app.post('/predict')
async def predict(transaction:Transaction,request:Request):
    body = await request.json()
    print("Receiver Json :",body)
    input_data = pd.DataFrame([transaction.dict()])
    prediction = model.predict(input_data)[0]
    print(prediction)
    return {'prediction':int(prediction)}
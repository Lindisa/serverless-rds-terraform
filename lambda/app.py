import psycopg2
import os

def lambda_handler(event, context):
    try:
        conn = psycopg2.connect(
            host=os.environ['DB_HOST'],
            port=os.environ['DB_PORT'],
            dbname=os.environ['DB_NAME'],
            user=os.environ['DB_USER'],
            password=os.environ['DB_PASS'],
            connect_timeout=5
        )

        cur = conn.cursor()
        cur.execute("SELECT version();")
        result = cur.fetchone()

        return {
            "statusCode": 200,
            "body": str(result)
        }

    except Exception as e:
        return {
            "statusCode": 500,
            "body": str(e)
        }

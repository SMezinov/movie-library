import uvicorn
from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from starlette.middleware.sessions import SessionMiddleware
from os import environ
from dotenv import load_dotenv
from fastapi.exceptions import RequestValidationError
from common.errors import validation_exception_handler
from routers.api import home_router
from routers.web import web_home_router

load_dotenv()

COOKIE_SECURE = environ.get('COOKIE_SECURE', 'False').lower() == 'true'
app = FastAPI()

app.add_exception_handler(RequestValidationError, validation_exception_handler)
app.add_middleware(SessionMiddleware, secret_key=environ["SESSION_SECRET"], same_site="lax", https_only=COOKIE_SECURE)
app.mount('/static', StaticFiles(directory='static'), name='static')

app.include_router(home_router)
app.include_router(web_user_router)




if __name__ == '__main__':
    uvicorn.run("main:app", reload=True)
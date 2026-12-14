import uvicorn
from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from routers.web.web_user_routers import web_user_router
from starlette.middleware.sessions import SessionMiddleware
from os import environ
from dotenv import load_dotenv
from fastapi.exceptions import RequestValidationError
from common.errors import validation_exception_handler


load_dotenv()

COOKIE_SECURE = environ.get('COOKIE_SECURE', 'False').lower() == 'true'
app = FastAPI()

app.add_exception_handler(RequestValidationError, validation_exception_handler)
app.add_middleware(SessionMiddleware, secret_key=environ["SESSION_SECRET"], same_site="lax", https_only=COOKIE_SECURE)
app.mount('/static', StaticFiles(directory='static'), name='static')

app.include_router(user_router)




if __name__ == '__main__':
    uvicorn.run("main:app", reload=True)
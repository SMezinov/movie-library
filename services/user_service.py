from pwdlib import PasswordHash
from data.database.connection import read_query
from data.models.user import User, LoginData


password_hash = PasswordHash.recommended()


def get_user_by_id(user_id: int) -> User | None:
    data = read_query('''SELECT u.user_id, u.username, r.role_name, u.is_blocked FROM users u JOIN roles r ON u.role_id = r.role_id WHERE u.user_id = ?;''',
                      (user_id,)
                      )

    if not data:
        return None

    return User(user_id=data[0][0], username=data[0][1], role_name=data[0][2], is_blocked=data[0][3])


def get_user_by_username(username: str) -> User | None:
    data = read_query('''SELECT u.user_id, u.username, r.role_name, u.is_blocked FROM users u JOIN roles r ON u.role_id = r.role_id WHERE u.username = ?;''',
                      (username,)
                      )

    if not data:
        return None

    return User(user_id=data[0][0], username=data[0][1], role_name=data[0][2], is_blocked=data[0][3])


def login(login_data: LoginData) -> User | None:
    data = read_query('''SELECT u.user_id, u.username, r.role_name, u.is_blocked, u.password_hash FROM users u JOIN roles r ON u.role_id = r.role_id WHERE u.username = ?;''',
                      (login_data.username,)
                      )

    if not data:
        return None

    user_id, username, role_name, is_blocked, hashed_password = data[0]

    if is_blocked:
        return None

    if not password_hash.verify(login_data.password, hashed_password):
        return None

    return User(user_id=user_id, username=username, role_name=role_name, is_blocked=is_blocked)



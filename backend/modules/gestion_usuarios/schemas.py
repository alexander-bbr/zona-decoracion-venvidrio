# backend/modules/gestion_usuarios/schemas.py
from pydantic import BaseModel, Field, validator
from typing import Optional, List


# ESQUEMAS PARA USUARIO
# 1. Crear usuario
class UsuarioCrear(BaseModel):
    cedula: str = Field(alias="cedula")
    carnet_usuario: str = Field(alias="carnetUsuario")
    contrasena: str = Field(alias="contrasena")
    nombres: str = Field(alias="nombres")
    apellidos: str = Field(alias="apellidos")
    telefono: Optional[str] = Field(default=None, alias="telefono")
    correo: str = Field(alias="correo")
    cargo: str = Field(alias="cargo")
    notificaciones: bool = Field(default=True, alias="notificaciones")
    activo_usuario: bool = Field(default=True, alias="activoUsuario")
    ids_permisos: List[int] = Field(default_factory=list, alias="idsPermisos")

    @validator("cargo")
    @classmethod
    def normalizar_cargo(cls, valor):
        return valor.lower()

    class Config:
        allow_population_by_field_name = True


# 2. Editar usuario
class UsuarioEditar(BaseModel):
    cedula: str = Field(alias="cedula")
    carnet_usuario: str = Field(alias="carnetUsuario")
    contrasena: Optional[str] = Field(default=None, alias="contrasena")
    nombres: str = Field(alias="nombres")
    apellidos: str = Field(alias="apellidos")
    telefono: Optional[str] = Field(default=None, alias="telefono")
    correo: str = Field(alias="correo")
    cargo: str = Field(alias="cargo")
    notificaciones: bool = Field(alias="notificaciones")
    activo_usuario: bool = Field(alias="activoUsuario")
    ids_permisos: List[int] = Field(default_factory=list, alias="idsPermisos")

    @validator("cargo")
    @classmethod
    def normalizar_cargo(cls, valor):
        return valor.lower()

    class Config:
        allow_population_by_field_name = True


# 3. Mostrar datos del usuario
class UsuarioResponde(BaseModel):
    id_usuario: int
    cedula: str
    carnet_usuario: str
    nombres: str
    apellidos: str
    telefono: Optional[str] = None
    correo: str
    cargo: str
    notificaciones: bool
    activo_usuario: bool

    class Config:
        orm_mode = True


# ESQUEMAS PARA PERMISOS
# 4. Catálogo de permisos
class PermisoModuloResponde(BaseModel):
    id_permisom: int
    modulo: str
    accion: str

    class Config:
        orm_mode = True


# ESQUEMA COMBINADO DE RESPUESTA
# 5. Obtener usuario para editar
class UsuarioCompletoResponde(BaseModel):
    usuario: UsuarioResponde
    permisos: List[PermisoModuloResponde]
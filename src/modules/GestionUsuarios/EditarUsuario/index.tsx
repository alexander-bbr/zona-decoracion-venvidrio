import { useEffect, useState, type FormEvent } from "react";
import { useNavigate, useParams } from "react-router-dom";
import { HeaderForm } from "../../../components/HeaderForm";
import styles from "./editar-usuario.module.css";

type PermisoCatalogo = {
  id_permisom: number;
  modulo: string;
  accion: string;
};

type UsuarioDetail = {
  usuario: {
    id_usuario: number;
    cedula: string;
    carnet_usuario: string;
    nombres: string;
    apellidos: string;
    telefono: string;
    correo: string;
    cargo: string;
    notificaciones: boolean;
    activo_usuario: boolean;
  };
  permisos: PermisoCatalogo[];
};

type FormData = {
  cedula: string;
  carnetUsuario: string;
  nombres: string;
  apellidos: string;
  telefono: string;
  correo: string;
  cargo: string;
  notificaciones: boolean;
  activoUsuario: boolean;
  contrasena: string;
  idsPermisos: number[];
};

const API_USUARIOS = "http://127.0.0.1:8000/api/usuarios";
const API_CATALOGO_PERMISOS =
  "http://127.0.0.1:8000/api/usuarios/permisos/catalogo";

const convertirNombrePropio = (value: string): string =>
  value
    .toLocaleLowerCase("es")
    .replace(
      /(^|[\s'-])([^\s'-])/g,
      (_match, separador: string, letra: string) =>
        `${separador}${letra.toLocaleUpperCase("es")}`,
    );

export const EditarUsuario = () => {
  const { id } = useParams<{ id: string }>();

  if (!id) {
    return <p className={styles.error}>ID de usuario inválido.</p>;
  }

  return <CargarUsuario idUsuario={id} />;
};

const CargarUsuario = ({ idUsuario }: { idUsuario: string }) => {
  const navigate = useNavigate();
  const [formData, setFormData] = useState<FormData>({
    cedula: "",
    carnetUsuario: "",
    nombres: "",
    apellidos: "",
    telefono: "",
    correo: "",
    cargo: "",
    notificaciones: true,
    activoUsuario: true,
    contrasena: "",
    idsPermisos: [],
  });
  const [catalogoPermisos, setCatalogoPermisos] = useState<PermisoCatalogo[]>(
    [],
  );
  const [cargando, setCargando] = useState(true);
  const [cargandoPermisos, setCargandoPermisos] = useState(true);
  const [error, setError] = useState("");
  const [guardando, setGuardando] = useState(false);
  const [mostrarPassword, setMostrarPassword] = useState(false);

  // Cargar catálogo de permisos
  useEffect(() => {
    const cargarPermisos = async () => {
      try {
        const response = await fetch(API_CATALOGO_PERMISOS);
        if (!response.ok) {
          throw new Error("Error al cargar permisos");
        }
        const data = await response.json();
        const permisosArray = data.data || [];
        setCatalogoPermisos(permisosArray);
      } catch (err) {
        console.error("Error al cargar catálogo de permisos:", err);
        setError("No se pudieron cargar los permisos disponibles");
      } finally {
        setCargandoPermisos(false);
      }
    };
    cargarPermisos();
  }, []);

  // Cargar datos del usuario
  useEffect(() => {
    const cargarUsuario = async () => {
      setCargando(true);
      setError("");
      try {
        const response = await fetch(`${API_USUARIOS}/${idUsuario}`);
        if (!response.ok) {
          const data = await response.json().catch(() => null);
          throw new Error(
            data?.detail ??
              (response.status === 404
                ? "El usuario especificado no existe."
                : `Error al cargar usuario: ${response.status}`),
          );
        }
        const data = await response.json();
        const usuarioDetail: UsuarioDetail = data.data;

        setFormData({
          cedula: usuarioDetail.usuario.cedula,
          carnetUsuario: usuarioDetail.usuario.carnet_usuario,
          nombres: convertirNombrePropio(usuarioDetail.usuario.nombres),
          apellidos: convertirNombrePropio(usuarioDetail.usuario.apellidos),
          telefono: usuarioDetail.usuario.telefono || "",
          correo: usuarioDetail.usuario.correo,
          cargo: usuarioDetail.usuario.cargo,
          notificaciones: usuarioDetail.usuario.notificaciones,
          activoUsuario: usuarioDetail.usuario.activo_usuario,
          contrasena: "", // La contraseña se deja vacía para que sea opcional
          idsPermisos: usuarioDetail.permisos.map((p) => p.id_permisom),
        });
      } catch (loadError) {
        setError(
          loadError instanceof Error
            ? loadError.message
            : "Error al cargar usuario.",
        );
      } finally {
        setCargando(false);
      }
    };
    cargarUsuario();
  }, [idUsuario]);

  const handleChange = (
    e: React.ChangeEvent<
      HTMLInputElement | HTMLSelectElement | HTMLTextAreaElement
    >,
  ) => {
    const { name, value } = e.target;
    const checked = (e.target as HTMLInputElement).checked;

    if (name === "activoUsuario" || name === "notificaciones") {
      setFormData((prev) => ({
        ...prev,
        [name]: checked,
      }));
    } else if (name === "nombres" || name === "apellidos") {
      setFormData((prev) => ({
        ...prev,
        [name]: convertirNombrePropio(value),
      }));
    } else if (name === "cargo") {
      setFormData((prev) => ({
        ...prev,
        cargo: value,
      }));
    } else {
      setFormData((prev) => ({
        ...prev,
        [name]: value,
      }));
    }
  };

  const handlePermisoChange = (idPermiso: number, checked: boolean) => {
    setFormData((prev) => {
      let nuevosPermisos = [...prev.idsPermisos];
      if (checked) {
        if (!nuevosPermisos.includes(idPermiso)) {
          nuevosPermisos.push(idPermiso);
        }
      } else {
        nuevosPermisos = nuevosPermisos.filter((id) => id !== idPermiso);
      }
      return {
        ...prev,
        idsPermisos: nuevosPermisos,
      };
    });
  };

  const todosLosPermisosSeleccionados =
    catalogoPermisos.length > 0 &&
    catalogoPermisos.every((permiso) =>
      formData.idsPermisos.includes(permiso.id_permisom),
    );

  const handleAlternarTodosLosPermisos = () => {
    setFormData((prev) => ({
      ...prev,
      idsPermisos: todosLosPermisosSeleccionados
        ? []
        : catalogoPermisos.map((permiso) => permiso.id_permisom),
    }));
  };

  const isPermisoSeleccionado = (idPermiso: number): boolean => {
    return formData.idsPermisos.includes(idPermiso);
  };

  const renderPermisosPorModulo = () => {
    if (!Array.isArray(catalogoPermisos) || catalogoPermisos.length === 0) {
      return <p className={styles.sinPermisos}>No hay permisos disponibles</p>;
    }

    const grupos: { [modulo: string]: PermisoCatalogo[] } = {};
    catalogoPermisos.forEach((permiso) => {
      if (!grupos[permiso.modulo]) {
        grupos[permiso.modulo] = [];
      }
      grupos[permiso.modulo].push(permiso);
    });

    return Object.entries(grupos).map(([modulo, permisos]) => (
      <div key={modulo} className={styles.modulo}>
        <h4 className={styles.moduloTitulo}>{modulo}</h4>
        <div className={styles.permisos}>
          {permisos.map((permiso) => (
            <div key={permiso.id_permisom} className={styles.checkboxGrupo}>
              <label className={styles.checkboxLabel}>
                <input
                  type="checkbox"
                  checked={isPermisoSeleccionado(permiso.id_permisom)}
                  onChange={(e) =>
                    handlePermisoChange(permiso.id_permisom, e.target.checked)
                  }
                  disabled={cargandoPermisos}
                  className={styles.checkboxInput}
                />
                <span className={styles.checkboxTexto}>{permiso.accion}</span>
              </label>
            </div>
          ))}
        </div>
      </div>
    ));
  };

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError("");
    setGuardando(true);

    // Validaciones
    if (!formData.cedula.trim()) {
      setError("La cédula es obligatoria.");
      setGuardando(false);
      return;
    }
    if (!formData.carnetUsuario.trim()) {
      setError("El carnet es obligatorio.");
      setGuardando(false);
      return;
    }
    if (!formData.nombres.trim()) {
      setError("Los nombres son obligatorios.");
      setGuardando(false);
      return;
    }
    if (!formData.apellidos.trim()) {
      setError("Los apellidos son obligatorios.");
      setGuardando(false);
      return;
    }
    if (!formData.correo.trim()) {
      setError("El correo es obligatorio.");
      setGuardando(false);
      return;
    }
    if (!formData.cargo) {
      setError("Debes seleccionar un cargo.");
      setGuardando(false);
      return;
    }

    // Validación de contraseña (opcional en edición, pero si se ingresa debe tener mínimo 8)
    if (formData.contrasena && formData.contrasena.length < 8) {
      setError("La contraseña debe tener al menos 8 caracteres.");
      setGuardando(false);
      return;
    }

    try {
      // Construir el payload: contrasena como null si está vacía
      const payload = {
        cedula: formData.cedula,
        carnetUsuario: formData.carnetUsuario,
        nombres: formData.nombres,
        apellidos: formData.apellidos,
        telefono: formData.telefono,
        correo: formData.correo,
        cargo: formData.cargo.toLowerCase(),
        notificaciones: formData.notificaciones,
        activoUsuario: formData.activoUsuario,
        idsPermisos: formData.idsPermisos,
        // Si el campo está vacío, enviamos null. Si tiene valor, enviamos la contraseña.
        contrasena:
          formData.contrasena.trim() === "" ? null : formData.contrasena,
      };

      const response = await fetch(`${API_USUARIOS}/${idUsuario}`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.detail || "Error al actualizar usuario.");
      }

      alert("¡Usuario editado exitosamente!");
      navigate("/gestion-usuarios");
    } catch (submitError) {
      setError(
        submitError instanceof Error
          ? submitError.message
          : "Error al actualizar usuario.",
      );
    } finally {
      setGuardando(false);
    }
  };

  const handleReset = () => {
    const cargarUsuario = async () => {
      try {
        const response = await fetch(`${API_USUARIOS}/${idUsuario}`);
        if (response.ok) {
          const data = await response.json();
          const usuarioDetail: UsuarioDetail = data.data;
          setFormData({
            cedula: usuarioDetail.usuario.cedula,
            carnetUsuario: usuarioDetail.usuario.carnet_usuario,
            nombres: convertirNombrePropio(usuarioDetail.usuario.nombres),
            apellidos: convertirNombrePropio(usuarioDetail.usuario.apellidos),
            telefono: usuarioDetail.usuario.telefono || "",
            correo: usuarioDetail.usuario.correo,
            cargo: usuarioDetail.usuario.cargo,
            notificaciones: usuarioDetail.usuario.notificaciones,
            activoUsuario: usuarioDetail.usuario.activo_usuario,
            contrasena: "",
            idsPermisos: usuarioDetail.permisos.map((p) => p.id_permisom),
          });
        }
      } catch {
        // Ignorar errores en reset
      }
    };
    cargarUsuario();
    setError("");
  };

  if (cargando) {
    return <p className={styles.loading}>Cargando usuario...</p>;
  }

  return (
    <form className={`${styles.form} content`} onSubmit={handleSubmit}>
      <HeaderForm />

      <h3 className={styles.title}>Editar Usuario #{idUsuario}</h3>

      <section className={styles.formData}>
        <fieldset className={styles.fieldset}>
          <legend className={styles.legend}>Información Personal</legend>

          <div className={styles.inputWrapper}>
            <label htmlFor="cedula">
              Cédula <span className={styles.requireSymbol}>*</span>
            </label>
            <input
              id="cedula"
              name="cedula"
              type="text"
              value={formData.cedula}
              onChange={handleChange}
              required
              placeholder="Ej: 12345678"
            />
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="carnetUsuario">
              Carnet <span className={styles.requireSymbol}>*</span>
            </label>
            <input
              id="carnetUsuario"
              name="carnetUsuario"
              type="text"
              value={formData.carnetUsuario}
              onChange={handleChange}
              required
              placeholder="Ej: USR-001"
            />
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="nombres">
              Nombres <span className={styles.requireSymbol}>*</span>
            </label>
            <input
              id="nombres"
              name="nombres"
              type="text"
              value={formData.nombres}
              onChange={handleChange}
              required
              placeholder="Ej: Juan Carlos"
            />
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="apellidos">
              Apellidos <span className={styles.requireSymbol}>*</span>
            </label>
            <input
              id="apellidos"
              name="apellidos"
              type="text"
              value={formData.apellidos}
              onChange={handleChange}
              required
              placeholder="Ej: Pérez González"
            />
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="telefono">Teléfono</label>
            <input
              id="telefono"
              name="telefono"
              type="tel"
              value={formData.telefono}
              onChange={handleChange}
              placeholder="Ej: 0412-1234567"
            />
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="correo">
              Correo <span className={styles.requireSymbol}>*</span>
            </label>
            <input
              id="correo"
              name="correo"
              type="email"
              value={formData.correo}
              onChange={handleChange}
              required
              placeholder="Ej: usuario@empresa.com"
            />
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="cargo">
              Cargo <span className={styles.requireSymbol}>*</span>
            </label>
            <select
              id="cargo"
              name="cargo"
              value={formData.cargo}
              onChange={handleChange}
              required
            >
              <option value="">Selecciona un cargo</option>
              <option value="administrador">Administrador</option>
              <option value="operador">Operador</option>
            </select>
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="notificaciones">Envío de Notificaciones</label>
            <div className={styles.checkboxWrapper}>
              <input
                id="notificaciones"
                name="notificaciones"
                type="checkbox"
                checked={formData.notificaciones}
                onChange={handleChange}
                className={styles.checkboxEstado}
              />
            </div>
          </div>

          <div className={styles.inputWrapper}>
            <label htmlFor="activoUsuario">Estado</label>
            <div className={styles.checkboxWrapper}>
              <input
                id="activoUsuario"
                name="activoUsuario"
                type="checkbox"
                checked={formData.activoUsuario}
                onChange={handleChange}
                className={styles.checkboxEstado}
              />
              <label htmlFor="activoUsuario" className={styles.estadoLabel}>
                {formData.activoUsuario ? "Activo" : "Inactivo"}
              </label>
            </div>
          </div>
        </fieldset>

        <fieldset className={styles.fieldset}>
          <legend className={styles.legend}>Seguridad</legend>
          <div className={styles.inputWrapper}>
            <label htmlFor="contrasena">
              Nueva Contraseña{" "}
              <small className={styles.optionalHint}>(opcional)</small>
            </label>
            <div className={styles.passwordWrapper}>
              <input
                id="contrasena"
                name="contrasena"
                type={mostrarPassword ? "text" : "password"}
                value={formData.contrasena}
                onChange={handleChange}
                minLength={8}
              />
              <button
                type="button"
                onClick={() => setMostrarPassword(!mostrarPassword)}
                className={styles.togglePassword}
              >
                {mostrarPassword ? "Ocultar" : "Mostrar"}
              </button>
            </div>
            <small className={styles.advice}>
              Déjalo vacío si no deseas cambiar la contraseña. Mínimo 8
              caracteres si se ingresa.
            </small>
          </div>
        </fieldset>

        <fieldset className={styles.fieldset}>
          <legend className={styles.legend}>Permisología</legend>
          <div className={styles.permisosCabecera}>
            <p className={styles.permisosDescripcion}>
              Selecciona los permisos que tendrá el usuario en el sistema.
            </p>
            <button
              type="button"
              className={styles.alternarPermisos}
              onClick={handleAlternarTodosLosPermisos}
              disabled={cargandoPermisos || catalogoPermisos.length === 0}
            >
              {todosLosPermisosSeleccionados
                ? "Desactivar Todos"
                : "Activar Todos"}
            </button>
          </div>

          {cargandoPermisos ? (
            <div className={styles.loadingPermisos}>
              <p>Cargando permisos disponibles...</p>
            </div>
          ) : (
            <div className={styles.modulosContainer}>
              {renderPermisosPorModulo()}
            </div>
          )}
        </fieldset>

        {error && <p className={styles.error}>{error}</p>}

        <div className={styles.buttonWrapper}>
          <button
            type="submit"
            className={styles.saveButton}
            disabled={guardando || cargandoPermisos}
          >
            {guardando ? "Actualizando..." : "Actualizar"}
          </button>
          <button
            type="button"
            className={styles.resetButton}
            onClick={handleReset}
            disabled={guardando || cargandoPermisos}
          >
            Resetear
          </button>
        </div>
      </section>
    </form>
  );
};

Perfeito 🔥 Vinicius!
Abaixo está o **README final completo**, em **Markdown profissional**, com tudo unificado:
✅ Introdução e overview do projeto
✅ Explicações técnicas (forks, mutex, scientific notation, getters/setters)
✅ Tabela de erros de pthread
✅ Estrutura de diretórios com responsabilidades
✅ E um **Table of Contents clicável** para navegação no GitHub.

---

````markdown
# 🍽️ Philosophers

> *“Even philosophers need to eat... but not at the same time.”*  
A multithreaded simulation of the classic **Dining Philosophers Problem**, written in **C** using `pthread`.  
This project focuses on **thread synchronization**, **deadlock prevention**, and **data safety** in concurrent systems.

---

## 🧭 Table of Contents

1. [🧠 What is a Philosopher?](#-what-is-a-philosopher)
2. [🍴 What is a Fork?](#-what-is-a-fork)
3. [📐 Scientific Notation in C](#-scientific-notation-in-c)
4. [🧩 Getters and Setters in C](#-getters-and-setters-in-c)
5. [🪵 Directory Structure & Responsibilities](#-directory-structure--responsibilities)
6. [🔒 Mutex & Pthread Errors Reference](#-mutex--pthread-errors-reference)
7. [⚙️ Compilation & Execution](#️-compilation--execution)

---

## 🧠 What is a Philosopher?

Each **philosopher** is represented by a `struct` containing:
- `philo_id` – the philosopher's unique identifier  
- `*left_fork` / `*right_fork` – pointers to neighboring forks  
- `nbr_meal` – number of meals eaten  
- …and other data relevant to timing and synchronization.

Each philosopher acts as a **thread**, interacting with shared mutexes (forks).

### 🧮 Fork Position Logic

- `right_fork = philo_id - 1`  
- `left_fork = (philo_position + 1) % philo_nbr`  
- `philo_position = philo_id - 1`

This ensures the table is **circular**, connecting the last philosopher to the first fork.

---

## 🍴 What is a Fork?

A **fork** is represented by a **mutex** — short for *mutual exclusion* — ensuring only one philosopher can use it at a time.

### 🧱 Mutex Logic
1. **Lock:** thread locks the fork before using it.  
2. **Exclusive Access:** no other thread can use that fork.  
3. **Unlock:** thread releases the fork after finishing.

```c
pthread_mutex_lock(&fork);
eat();
pthread_mutex_unlock(&fork);
````

Without this, two philosophers could access the same fork simultaneously, causing race conditions.

---

## 📐 Scientific Notation in C

Used to express very large or small numbers with powers of 10:

| Unit          | Seconds     | Notation |
| ------------- | ----------- | -------- |
| 1 millisecond | 0.001       | 1e-3     |
| 1 microsecond | 0.000001    | 1e-6     |
| 1 nanosecond  | 0.000000001 | 1e-9     |

Example:

```c
double ms = 5e-3; // 5 milliseconds
```

---

## 🧩 Getters and Setters in C

### 💡 What They Are

In C, **getters** and **setters** are simple functions that control how data inside a struct is accessed and modified.

```c
typedef struct s_philo {
    int meals_eaten;
} t_philo;

int get_meals(t_philo *p) { return p->meals_eaten; }
void set_meals(t_philo *p, int v) { p->meals_eaten = v; }
```

### 🧵 Thread-Safe Getters/Setters

Used in **multithreading** to prevent race conditions.

```c
typedef struct s_data {
    int value;
    pthread_mutex_t lock;
} t_data;

void set_value(t_data *d, int v) {
    pthread_mutex_lock(&d->lock);
    d->value = v;
    pthread_mutex_unlock(&d->lock);
}

int get_value(t_data *d) {
    int v;
    pthread_mutex_lock(&d->lock);
    v = d->value;
    pthread_mutex_unlock(&d->lock);
    return v;
}
```

✅ Guarantees that only one thread accesses the data at a time.

---

## 🪵 Directory Structure & Responsibilities

### ✨ Final Directory Layout

```
/philo_project
├── Makefile
├── philo.h
│
├── /src
│   ├── main.c
│   ├── dinner.c
│   ├── monitoring.c
│
├── /utils
│   ├── parsing.c
│   ├── utils.c
│   ├── init.c
│   
└── /sync
    ├── safe_functions.c
    ├── synchro_utils.c
    ├── getters_setters.c
    ├── write.c
```

### 🎯 Responsibilities

#### 1. Root (`/philo_project`)

| File         | Responsibility                                  |
| ------------ | ----------------------------------------------- |
| **Makefile** | Contains compilation rules.                     |
| **philo.h**  | Main header: structures, constants, prototypes. |

#### 2. `/src` — Core Simulation Logic

| File             | Responsibility                                         |
| ---------------- | ------------------------------------------------------ |
| **main.c**       | Entry point. Calls parsing, init, and dinner.          |
| **dinner.c**     | Philosopher routine: take forks → eat → sleep → think. |
| **monitoring.c** | Checks if a philosopher died or all meals are done.    |

#### 3. `/utils` — Initialization & Time Helpers

| File          | Responsibility                                      |
| ------------- | --------------------------------------------------- |
| **parsing.c** | Parses CLI arguments.                               |
| **init.c**    | Allocates and initializes philosophers and mutexes. |
| **utils.c**   | Utility functions (gettime, conversions, etc.).     |

#### 4. `/sync` — Thread Synchronization

| File                  | Responsibility                                        |
| --------------------- | ----------------------------------------------------- |
| **safe_functions.c**  | Wrappers for pthread calls with error handling.       |
| **synchro_utils.c**   | Custom synchronization logic (thinking, forks, etc.). |
| **getters_setters.c** | Thread-safe access to shared variables.               |
| **write.c**           | Handles terminal output with a write mutex.           |

---

## 🔒 Mutex & Pthread Errors Reference

### `pthread_mutex_unlock()`

| Error      | Description                    |
| ---------- | ------------------------------ |
| **EINVAL** | Invalid mutex.                 |
| **EPERM**  | Thread does not hold the lock. |

### `pthread_mutex_lock()`

| Error       | Description                                   |
| ----------- | --------------------------------------------- |
| **EINVAL**  | Invalid mutex.                                |
| **EDEADLK** | Deadlock detected (thread already owns lock). |

### `pthread_mutex_init()`

| Error      | Description                          |
| ---------- | ------------------------------------ |
| **EINVAL** | Invalid attributes.                  |
| **ENOMEM** | Insufficient memory to create mutex. |

### `pthread_mutex_destroy()`

| Error      | Description         |
| ---------- | ------------------- |
| **EINVAL** | Invalid mutex.      |
| **EBUSY**  | Mutex still locked. |

---

### `pthread_create()`

| Error      | Description                                       |
| ---------- | ------------------------------------------------- |
| **EAGAIN** | Insufficient system resources to create a thread. |
| **EPERM**  | Insufficient permissions for thread attributes.   |
| **EINVAL** | Invalid thread attributes.                        |
| **ENOMEM** | Not enough memory.                                |

### `pthread_join()`

| Error       | Description                           |
| ----------- | ------------------------------------- |
| **ESRCH**   | Thread not found or already detached. |
| **EDEADLK** | Deadlock detected (joining self).     |
| **EINVAL**  | Thread is not joinable or ID invalid. |

### `pthread_detach()`

| Error      | Description                     |
| ---------- | ------------------------------- |
| **ESRCH**  | Thread not found.               |
| **EINVAL** | Already detached or invalid ID. |

---

## ⚙️ Compilation & Execution

### 🔧 Compile

```bash
make
```

### 🧹 Clean objects

```bash
make clean
```

### 🧼 Full cleanup

```bash
make fclean
```

### 🔁 Rebuild

```bash
make re
```

---

## 👨‍💻 Author

**Vinicius Moura**
Software Developer
🎨 | 42 Porto Student | C Developer

> “Coding is like philosophy: both require patience, logic, and good timing.”

---

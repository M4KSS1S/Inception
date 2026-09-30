Dockerfile
   ↓
Debian + MariaDB installed
   ↓
container starts
   ↓
ENTRYPOINT → script.sh
   ↓
first initialization?
   ├── yes → initialize DB
   │          ↓
   │       temporary MariaDB
   │          ↓
   │       wait until ready
   │          ↓
   │       create DB/user/permissions
   │          ↓
   │       shutdown temporary server
   │          ↓
   │       mark initialized
   │
   └── no → skip initialization
              ↓
        exec mariadbd
              ↓
        PID 1 = MariaDB
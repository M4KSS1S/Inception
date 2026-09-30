             CONTAINER STARTS
                    │
                    ▼
             script.sh PID 1
                    │
                    ▼
        Does .initialized exist?
             │             │
            NO            YES
             │             │
             ▼             │
   initialize data         │
             │             │
             ▼             │
  start temporary DB       │
  --skip-networking        │
             │             │
             ▼             │
      wait until ready     │
             │             │
             ▼             │
       execute SQL         │
             │             │
             ▼             │
        shutdown           │
             │             │
             ▼             │
      mark initialized     │
             │             │
             └──────┬──────┘
                    ▼
          exec mariadbd
                    │
                    ▼
              PID 1 = MariaDB
                    │
                    ▼
           container stays alive
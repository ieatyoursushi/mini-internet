# Future Directions for mini-internet:

1. **Separate HTTP and non-HTTP runtimes**
   - HTTP runtimes: microservices, static sites, WebSocket servers
   - Non-HTTP runtimes: general-purpose Node/Python console scripts or utilities

2. **Job / multi-task management**
   - Track PIDs for all background runtimes
   - Maintain input channels (FIFOs or files) for console runtimes
   - Cleanly start, stop, and interact with individual runtimes

3. **Automatic browser integration**
   - Open each HTTP runtime in its own Chrome tab
   - Track ports dynamically to allow flexible allocation

4. **Inter-runtime communication**
   - HTTP → HTTP: standard API requests
   - Console → HTTP: via HTTP requests or wrapper endpoints
   - Console → Console: FIFOs, files, or local IPC
   - Experiment with WebSockets or message queues for real-time interaction

5. **Reproducible environment**
   - Use Nix to ensure consistent dev environment across machines

6. **Modular structure**
   - Each runtime in its own directory
   - Functions/scripts for starting, stopping, and managing runtimes
   - Maintain logs/output for monitoring


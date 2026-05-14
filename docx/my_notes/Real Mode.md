# Real Mode
It is a compatibility mode when all intel processors started when they are switched on.
- 1 MB of [[RAM]] accessible
    - Memory access is done through the segmentation of [[Segmentation Memory Model|memory model]].
    - It does not matter if the [[RAM]]'s size is more than 1GB, only 1MB size of address can be accessible.
- Based on the original x86 design #gibberish
    - In this model the processor acts as if it is a older intel processor from the 1970s.
    - We are going to have all the limitation as that of the older processor has many years ago.
- No security
    - no memory security, no hardware security.
    - A simple program can destroy our [[OS]] and there is no way for us to stop them.
- 16 bit's accessible at one time
    - We can only access to the 8bit and 16 bit registers.
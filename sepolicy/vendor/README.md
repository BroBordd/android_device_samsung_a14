Device sepolicy (.te / file_contexts / hwservice_contexts) goes here. Start empty.
Boot with the permissive kernel (build.sh p), collect `dmesg | grep avc`, then write rules.

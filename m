Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663478;
	b=Jf3/oEIZuVeURun3DwatSxW0LQprOvUOBMUuqJouUqgpB1dzPy14T7Dnkgw+kpI6zt17
	 XjXpokhYisjWXz3yP2+6vPhsypd1/z0eASXXdjwBNXFSGm+Rm3b+7mTzDv9wvwHCGiJjE
	 c12UHNCF5aZ84kgYztq1HKtYjrGummaUaPQhxAxRdFpqJsrhPPlO46p75xc6Abjhs2obX
	 GCO2iNozQnMDNyoBnc6a3ITlJPcttK/ydZ+2xdX6XnyS2IgAO0i5fHQ4ioffTIQPFoNSJ
	 crSDCw60mMoSOsa/pes4iusTn5A8+EUorfmaCv/sTRZACAP2c9jkxujXZiJnRg3hftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S9XQrZtieE8Eyii+xokl0MiFuSG2tAD/SrDrlhE3l9Q=;
	b=xiMr3FYAhgTy6X0nhySWzmszYWbCDNukytEGx5aBee4YWHX2T8qEmP/cc3uioKYZM5eB
	 2QvIDVDNzSACY7gH9CdZ6dWEbeiN9JlqASg5i4GsSkAiNawjw5LwpVUxchxnqXDVr7rc/
	 e2K5yfq+oDF4AVOZrVDnoIrMlEcGmycL78+wX+wLH5HZASvmDdkIMu6lU1ZcnsK8UTN/k
	 n8fRT8WnYgzDNFvx8se3Y4Apx7twCju1CTay48HafE32xgaoBoDbWonYDVGFT/M+HnCng
	 3nutG+QvI/ja5lrSpY+VSDfx/DRHb6vY4A1EFsaNfMerELltUiJdzYaCxS93NgVfZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlzfFXID;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC1606A68C
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 17:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDC1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlzfFXID
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so5735039eec.0
        for <mptcp@lists.linux.dev>; Mon, 07 Dec 2026 09:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663477; x=1797268277; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S9XQrZtieE8Eyii+xokl0MiFuSG2tAD/SrDrlhE3l9Q=;
        b=HlzfFXIDObBuawiWflTTRI5BO35Hf0SpwhacfbiDBILk/KUHXBDVkcsS3zozwJl3YG
         ZYq+tKR3KvA/r0Jn03vRt/ikOXCYdiaOnJnCIcC9We+TqbXGf3xCBX1f+YC+wPHF5LYK
         tB46KSnqyEe7ZFCCS0pUjVU1RVMc7kfsfSOcNSmtU4He6u1gdP1oxXc2Ln7+tLo9Z4/v
         x1C7unAapp4kmv22LhlqrQloodacwbc7f9bYrOmai293PuJ2sM12lo32zaJ/IyrH5vUC
         he0AVIzMKOjIq+PgYndsBr/TboluO1suvJjj6uCeVPGf/xVOjzcfeJpIAh2UxL7WcxuZ
         Lkqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663477; x=1797268277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9XQrZtieE8Eyii+xokl0MiFuSG2tAD/SrDrlhE3l9Q=;
        b=xHDi6C3bVl7/LJfQQDMgA+STuRoeMDTvNTDzmr71orP794AbAUBRfwQkBWmtpm6CVR
         jarZCJjBRVqb7rvW8k0kI6Cn2qI4Ipvnw+D7qlyfT3+KWRzspazWjkgddueML/qxe2l7
         84VinML0s+vlz3E+isIAtts9/dqigOFsMjK+RpnC5Vm6J1S1JcFYBy6GRUQnGdrD1Ysk
         5v56ZyrKqnaOs76RFNMcXJ1G8CwpPsJXmFupuxjJSZT/iVJrRkBiZ7ULdw94lSRt/BrT
         zz06fgKBosTSfAE1/20KB7E8mRi8I9Gsl7aKNaA5/x8h0gHY5dzwgmzeHhYblhAIDXac
         oGyQ==
X-Forwarded-Encrypted: i=1; AL+hErFtgdFEE6DLvqPUJ00KFwmfbsT2/WidzGCITnuqvlRtvYm/Hh6zu6hbNW8AYTTeUWltKy6ICA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHTiVNidqRvGQaXlRLn4trf8+w/8RRA5noeXaOaie3HTj9oN16N
	ZpHXjAoOrrmO0RHxd8TgYYtcdGVTLMM/nsnVXPBVRinaP5vv+wxySLZJ
X-Gm-Gg: AZFdTZeKc+63JlEffSwYzxBHW+93a/6sGiOxvjEHhs8iZfAcliiivZbNV4iAtPYctwD
	Di/tifQIr0JdTwGSVWNOPXZYgkTvtbWoOiit+qjihGpiFZphs01KiIr2TWpgVLskff2tiezvGCY
	UCSlX4FOixdOZPjJ/W41WRnNdLTKVg1qnvYCDfuYD0alsPiWaDNhuSJvFgv10vIDbAF+dcf25qs
	sUcFYv9cK05bUYy4Jv6qlXrlIBfQxwnXa7ahNHZny0yT+dMrwYU2wa0lLViNQRPSmbc1v4VihP6
	9CO6qfHRPqOnnC0QaoPCfCYYV6oRSl9GdlSK7oed3Z4iJh2aZtIk4UvvWkNfYoZXju1ahOUHdSn
	nTfyDNnwGWaGpsB/nwQ8R8PaczZtV93hUF+YqInF7Fi9iCNBcLJTwvdm54AP8t/YC+rnJVpaRd3
	bM7rPNS6KdWIRnf64gefvtaFVRFlD2RTW8w5s6f3inKDFeKITkUWosH//iNwL1SKTNLxMb6xp/G
	pIkXwTQ1rkPhOk5c1BnbqBc9ZRR1MKKRdcNJVWfTPXhDb5/N3yuPEFFFDeWQcK3yL/o3R4ZqqJT
	xG9DM8Z0okPJ6HdHkPXCDsvke9j4p8YkZWhajEF+SMeqbOagD63/fiPbYPToJd2BorLFJQcnTPH
	Uxg==
X-Received: by 2002:a05:7301:f24:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38751fc5337mr12247309eec.5.1796663476379;
        Mon, 07 Dec 2026 09:11:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm45771014eec.4.2026.12.07.09.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:11:15 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	linux-sctp@vger.kernel.org,
	bpf@vger.kernel.org,
	co+c4bff1ab7d214997@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
Date: Mon,  7 Dec 2026 09:11:02 -0800
Message-ID: <20261207171102.3101477-1-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

sock_copy() calls security_sk_clone() while newsk is only partially
copied: newsk->sk_bpf_storage still points to the parent's storage,
newsk->sk_omem_alloc and locks are not initialized, and sk_clone()
only sets newsk->sk_refcnt to 2 later.

An lsm/sk_clone_security BPF program calling bpf_sk_storage_get() on
newsk reads or modifies the parent's storage even without BPF_F_CLONE.
With BPF_SK_STORAGE_GET_F_CREATE and init_on_alloc off,
refcount_inc_not_zero(&newsk->sk_refcnt) can succeed on uninitialized
slab bytes and publish storage to newsk->sk_bpf_storage, which
sk_clone() immediately overwrites with NULL. Freeing newsk then skips
bpf_sk_storage_free() and leaves a dangling owner pointer in the map:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_uncharge (net/core/bpf_sk_storage.c:308)
  Write of size 4 at addr ffff88800dda8170 by task kworker/u4:2/33
  Call Trace:
   bpf_sk_storage_uncharge (net/core/bpf_sk_storage.c:308)
   bpf_selem_unlink_nofail (kernel/bpf/bpf_local_storage.c:424)
   bpf_local_storage_map_free (kernel/bpf/bpf_local_storage.c:878)
   bpf_map_free_deferred (kernel/bpf/syscall.c:933)
   process_one_work (kernel/workqueue.c:3495)
   worker_thread (kernel/workqueue.c:3659)
   ...
  Allocated by task 131:
   sk_prot_alloc (net/core/sock.c:2275)
   sk_clone (net/core/sock.c:2517)
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
   ...
  Last potentially related work creation:
   __sk_destruct (net/core/sock.c:2420)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2265)
   ...

Move security_sk_clone() out of sock_copy() to after newsk is
initialized and before it is exposed: before security_inet_csk_clone()
in inet_csk_clone_lock() and mptcp_sk_clone_init(), and before
sctp_sock_migrate() in sctp_clone_sock().

Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM programs")
Reported-by: <co+c4bff1ab7d214997@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v3:
  - Drop Assisted-by tag, sk_clone() kerneldoc, bpf_sk_storage.{h,c}
    changes, and sk_prot_alloc() initialization (Kuniyuki Iwashima).
v2: https://lore.kernel.org/netdev/20261205172057.53933-2-bestswngs@gmail.com/
v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@gmail.com/

 net/core/sock.c                 | 1 -
 net/ipv4/inet_connection_sock.c | 1 +
 net/mptcp/protocol.c            | 1 +
 net/sctp/socket.c               | 2 ++
 4 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 5675053625e6..fda72d07bb24 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const struct sock *osk)
 
 #ifdef CONFIG_SECURITY_NETWORK
 	nsk->sk_security = sptr;
-	security_sk_clone(osk, nsk);
 #endif
 }
 
diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index aa0678a1823d..68ad8e198110 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1277,6 +1277,7 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 
 	inet_clone_ulp(req, newsk, priority);
 
+	security_sk_clone(sk, newsk);
 	security_inet_csk_clone(newsk, req);
 
 	return newsk;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bba84018cb67..990133baa18b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3767,6 +3767,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 	msk->subflow_id = 2;
 
 	sock_reset_flag(nsk, SOCK_RCU_FREE);
+	security_sk_clone(sk, nsk);
 	security_inet_csk_clone(nsk, req);
 
 	/* this can't race with mptcp_close(), as the msk is
diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index 85ac4952e9cb..9e8c3bdc2083 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -4963,6 +4963,8 @@ static struct sock *sctp_clone_sock(struct sock *sk,
 	sk_sockets_allocated_inc(newsk);
 	sock_prot_inuse_add(sock_net(sk), newsk->sk_prot, 1);
 
+	security_sk_clone(sk, newsk);
+
 	err = sctp_sock_migrate(sk, newsk, asoc, type);
 	if (err)
 		goto out_release;
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484999;
	b=gqt+6xdgSSxEO76U9Pdt0Bw7MsJPeXqk53AeUHj11AAhxBt0AVCph48YzhW9/dpv0KAg
	 bycOd/XPPOaaYwzKO0fCdbxFEaEq9BifT/GpnXCbiuAEy2pd7zg5bia3LBrw4/NtSxFhF
	 9lYhOp2Fh/Rh1yPuqkZ+S0XK87uEWs+pMq8A7HKAhOUm7I4gGOc7/X2NXSMD8tXPdo04s
	 B/i1CBC6mM/EgyZalyYZ9faI2g+mmAWLN+Lg/GJPSwKgRjILGXDWwCUpRfTu8NHmI8Wkr
	 KeEFo2FF+G8M5dTZbr8Sx1aDlNYe4M+GD+Rph3zDIuHnFcFVaBUqpLKmhrZ2jqJRSCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484999;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b69raZGgBmFshKe28/YuHbSM6frSFOFrwMXPre3hzbk=;
	b=UdwiljwkqjI2eamnz88IcJo6/tChNPEFZtix0NbKeqC4qJFR4XfaqurEJr4voyPFHz5K
	 UVx24RAr6DhAuj/M5hUV0NbNNJwpyxulXAMeQlRi7ODdWsQmGf5Z0s14K4S2UL/eavtBY
	 uO0MkIoto6wnhVYhhPI/xPMkjHLq+4dh8LXw18UboFNmn8SW0Y8Sbl/59puX3acHmm7/A
	 RfP27+ghJVwO8R1/d7RrIqIElrZwy36x1ru+l1PghJbpq7uLeS7LXw3jMr47Trbl3EMC9
	 slnS7NVqanWIv+nyT/r+pICNhxS4TxbL0xVUKbp65QcmFhw603V26IZNiP7bdBpA6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nLBgE5gr;
	arc=none smtp.remote-ip=95.215.58.241
Received: from mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061E5606A320
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 05:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nLBgE5gr
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/unVOZWZeUaVMq0a5AFj4JIRX2VryFT9ZBuobFWbMaU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797484994; v=1; x=1798089794;
 b=nLBgE5grtCnFhRz3g0hmKrLIWTHplEEd6XB+GpDP31V4OCA/dTtgGlHNJbsV0lU0nN1HYZx8
 FtWVC+OPrp9KQKdc4QS9PdEStBA45ugnenk2C9xHBVFhKcRgBj3Roo/RqwEXzwkyUarKfeACg6P
 JG8bziufiOvrWHLSMFlc5qwg=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 345a49fa360e370d;
	Thu, 17 Dec 2026 05:23:14 +0000
X-Mizu-Trace-ID: 345a49fa360e370d
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	kuniyu@google.com,
	matttbe@kernel.org,
	pabeni@redhat.com
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Neal Cardwell <ncardwell@google.com>,
	bpf@vger.kernel.org
Subject: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback in bpf_sk_assign_tcp_reqsk()
Date: Thu, 17 Dec 2026 13:22:53 +0800
Message-ID: <20261217052255.182931-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

We are deploying BPF SYN Cookie.  The cookie in the ACK is validated
and decoded by a BPF prog at tc, and the kernel creates the reqsk from
what the prog passes to bpf_sk_assign_tcp_reqsk().

bpf_sk_assign_tcp_reqsk() returns -EINVAL for an MPTCP listener.
Go uses MPTCP by default for ListenConfig on Linux since 1.24, and
such a listener is expected to fall back to TCP when the client does
not use MPTCP.  So these applications cannot work with BPF SYN Cookie.

With BPF SYN Cookie, SYN-ACK is not sent by the kernel and MPTCP is
not negotiated, so the child should fall back to TCP.

An MPTCP listener can already take a TCP reqsk with is_mptcp 0.
subflow_syn_recv_sock() and subflow_ulp_clone() check is_mptcp first
and fall back to TCP without reading the MPTCP part of the reqsk.

So allow an MPTCP listener in the kfunc and keep allocating a TCP
reqsk.  In cookie_tcp_reqsk_init(), leave is_mptcp 0 for a BPF reqsk
and do not call mptcp_subflow_init_cookie_req().

Commit 84050f6a6892 ("tcp: do not pass a BPF reqsk to an MPTCP
listener") drops the ACK in cookie_bpf_check() if reuseport picks an
MPTCP listener, because mptcp_subflow_init_cookie_req() would write
past the TCP reqsk.  It is not called for a BPF reqsk now, so the drop
is not needed.

A listener created by the in-kernel PM is also an MPTCP listener, but
it is only for MP_JOIN and BPF SYN Cookie should not be used with it.
Add mptcp_subflow_pm_listener() and return -EINVAL for it in the
kfunc.

Another option was to allocate an MPTCP reqsk with mp_capable 0 in the
kfunc, like a SYN without MP_CAPABLE.  It needs a new alloc helper
that initialises the MPTCP part for the destructor, and a check for
!CONFIG_MPTCP_IPV6, so the TCP reqsk is simpler.

Note that the fallback is counted in MPCapableFallbackACK.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 include/net/mptcp.h   | 6 ++++++
 net/core/filter.c     | 7 +++++--
 net/ipv4/syncookies.c | 6 +++---
 net/mptcp/subflow.c   | 6 ++++++
 4 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/include/net/mptcp.h b/include/net/mptcp.h
index 53ec88673368..d9e1d1be50fb 100644
--- a/include/net/mptcp.h
+++ b/include/net/mptcp.h
@@ -226,6 +226,7 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 struct request_sock *mptcp_subflow_reqsk_alloc(const struct request_sock_ops *ops,
 					       struct sock *sk_listener,
 					       bool attach_listener);
+bool mptcp_subflow_pm_listener(const struct sock *ssk);
 /* Caller must hold an RCU read-side lock. */
 void mptcp_subflow_reqsk_clone(struct request_sock *req,
 			       struct request_sock *new_req);
@@ -320,6 +321,11 @@ static inline struct request_sock *mptcp_subflow_reqsk_alloc(const struct reques
 	return NULL;
 }
 
+static inline bool mptcp_subflow_pm_listener(const struct sock *ssk)
+{
+	return false;
+}
+
 /* Caller must hold an RCU read-side lock. */
 static inline void mptcp_subflow_reqsk_clone(struct request_sock *req,
 					     struct request_sock *new_req)
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26..a12d51aba9f3 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -12710,8 +12710,11 @@ __bpf_kfunc int bpf_sk_assign_tcp_reqsk(struct __sk_buff *s, struct sock *sk,
 		return -EINVAL;
 	}
 
-	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN ||
-	    sk_is_mptcp(sk))
+	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN)
+		return -EINVAL;
+
+	/* PM listener is only for MP_JOIN */
+	if (sk_is_mptcp(sk) && mptcp_subflow_pm_listener(sk))
 		return -EINVAL;
 
 	if (attrs->mss < min_mss)
diff --git a/net/ipv4/syncookies.c b/net/ipv4/syncookies.c
index f39600ee3f17..89a43d330dd8 100644
--- a/net/ipv4/syncookies.c
+++ b/net/ipv4/syncookies.c
@@ -296,7 +296,8 @@ static int cookie_tcp_reqsk_init(struct sock *sk, struct sk_buff *skb,
 	treq->syn_ect_snt = 0;
 
 #if IS_ENABLED(CONFIG_MPTCP)
-	treq->is_mptcp = sk_is_mptcp(sk);
+	/* BPF reqsk is a TCP one and falls back to TCP */
+	treq->is_mptcp = sk_is_mptcp(sk) && !req->syncookie;
 	if (treq->is_mptcp)
 		return mptcp_subflow_init_cookie_req(req, sk, skb);
 #endif
@@ -312,8 +313,7 @@ struct request_sock *cookie_bpf_check(struct sock *sk, struct sk_buff *skb)
 	skb->sk = NULL;
 	skb->destructor = NULL;
 
-	/* reuseport can pick an MPTCP listener: req is too small for it */
-	if (sk_is_mptcp(sk) || cookie_tcp_reqsk_init(sk, skb, req)) {
+	if (cookie_tcp_reqsk_init(sk, skb, req)) {
 		reqsk_free(req);
 		req = NULL;
 	}
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3c2aff563575..be2844db7e10 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -793,6 +793,12 @@ struct request_sock *mptcp_subflow_reqsk_alloc(const struct request_sock_ops *op
 }
 EXPORT_SYMBOL(mptcp_subflow_reqsk_alloc);
 
+/* A listener created by the in-kernel PM only accepts MP_JOIN */
+bool mptcp_subflow_pm_listener(const struct sock *ssk)
+{
+	return READ_ONCE(mptcp_subflow_ctx(ssk)->pm_listener);
+}
+
 /* validate hmac received in third ACK */
 static bool subflow_hmac_valid(const struct mptcp_subflow_request_sock *subflow_req,
 			       const struct mptcp_options_received *mp_opt)
-- 
2.43.0


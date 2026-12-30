Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643655;
	b=mAogch3gRf7KBZUCNRzXeoZRwgJp78fTLYhmf9Pf4k1ahpkZ/vnT7bm4CgAWyebGz2y9
	 m+SSRza13cQRVvVBd9zbxC4KTtpyXGqyBi9OFY8hl5V+AvikvDIxPgff6cFQ7tYkeyWrZ
	 q5RuhytqAMEQWJ8P+hXj6+TOToZoPcZVkd7mVjNMPlGh1nk+v6jPU966mh3wDv0uaFisz
	 fLbJkxRBTmKv14Raq97HNF38KuQKONjU9bcfcskFRZfcUct0UguRxtjUVnDOALVG/3zeN
	 Wr+u/m9aNZsdIMwJvf2abuFLc3AeKdPeIwLO65iKNTcswmBekNiMx7oI+DqQwhsazUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643655;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7LeJsHnZ5Q+0xI14z25rTW4mGt0i3xNYBtILH16ZLV4=;
	b=rSBaCJ6KdmHgTWnSBT+ndMoNPI/HKZnUlg1i1Imzp9uiaMtTldvR22feW4CSUhWllO51
	 EacLbcTccNeM+NX0GYi5T89/UDJX0KclEd1h9MKAInjA4981Yyuq5DmMZX+IAKGqRVbpF
	 XGvj8qIMC1/GcOWWVhSA5OKfFnDDlL8FKySSlo7EVEtVgqFe9nUC4EDBa0HRKGbkK6aA+
	 KBU/d/8WD1XJx0aWFicFNIjs3DNMiIxGfcINkBeMcL3ECEOt98yY+nJ+ZLbd5zZQ6w7Ds
	 P5yDGIk0jbY86JFoHDHTAe8nv41D9coRttUL5J6EH7xHC8rNw0mHcbqI4iaw1a08yRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7abTiMY;
	arc=none smtp.remote-ip=95.215.58.49
Received: from out-49.mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645C8606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 15:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7abTiMY
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=sjORnmake1xT0HomvlmfbayIr5/KV5EmdhlzgNhFpKo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798643652; v=1; x=1799248452;
 b=X7abTiMYy75X9+pmDNbM+4yg6inQs2UUYYOxMJVu/rXIPRadUv6MbGigqF3CflMzEHwz/Eqa
 QiZzWDNl2AmzL2/CW6EUBVKOl7bbvY0JUT2UiJfhFT6nGa/LLuKqNTWvDuVif0uJCZ48mxByN01
 x3A/PIwjfueYvx6yHAZRTKHg=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a2f5220f89d499dc;
	Wed, 30 Dec 2026 15:14:12 +0000
X-Mizu-Trace-ID: a2f5220f89d499dc
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v2 2/3] mptcp: sched: change scheduler sysctl atomically
Date: Wed, 30 Dec 2026 23:13:57 +0800
Message-ID: <20261230151358.573405-3-gang.yan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230151358.573405-1-gang.yan@linux.dev>
References: <20261230151358.573405-1-gang.yan@linux.dev>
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

From: Gang Yan <yangang@kylinos.cn>

The per-netns scheduler name is stored as an inline char[] buffer and
updated via strscpy() from the sysctl handler. A concurrent reader (e.g.
mptcp_init_sock() resolving the default scheduler) can observe a
half-written name. This is only possible with BPF schedulers: without
them, "default" can only be replaced by "default". READ_ONCE() does not
help here as it cannot read a multi-byte string atomically.

Following the tcp_congestion_control() model, store a pointer to the
immutable struct mptcp_sched_ops instead of the name string. A pointer
store is a single atomic word, so readers always observe a consistent
value, and mptcp_get_scheduler() can now return the ops directly
instead of going through mptcp_sched_find() again.  As for
tcp_congestion_control(), an unregistered scheduler stays pinned by
the netns default and keeps being selected until the sysctl is
rewritten or the netns is destroyed.  Note that selecting a scheduler
now pins its provider for the lifetime of the namespace -- the module,
or the struct_ops map for a BPF scheduler: it cannot be unloaded
until the sysctl is rewritten or the namespace is destroyed, and the
initial namespace is never destroyed.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/626
Co-developed-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 net/mptcp/ctrl.c     | 47 +++++++++++++++++++++++++++++++++-----------
 net/mptcp/protocol.c |  3 +--
 net/mptcp/protocol.h |  5 ++++-
 net/mptcp/sched.c    |  2 +-
 4 files changed, 41 insertions(+), 16 deletions(-)

diff --git a/net/mptcp/ctrl.c b/net/mptcp/ctrl.c
index 11472e20fa6f..45b8d3032f2b 100644
--- a/net/mptcp/ctrl.c
+++ b/net/mptcp/ctrl.c
@@ -40,7 +40,7 @@ struct mptcp_pernet {
 	u8 allow_join_initial_addr_port;
 	u8 pm_type;
 	u8 add_addr_v6_port_drop_ts;
-	char scheduler[MPTCP_SCHED_NAME_MAX];
+	struct mptcp_sched_ops __rcu *scheduler;
 	char path_manager[MPTCP_PM_NAME_MAX];
 };
 
@@ -91,9 +91,14 @@ const char *mptcp_get_path_manager(const struct net *net)
 	return mptcp_get_pernet(net)->path_manager;
 }
 
-const char *mptcp_get_scheduler(const struct net *net)
+static struct mptcp_sched_ops *mptcp_pernet_sched(struct mptcp_pernet *pernet)
 {
-	return mptcp_get_pernet(net)->scheduler;
+	return rcu_dereference(pernet->scheduler);
+}
+
+struct mptcp_sched_ops *mptcp_get_scheduler(const struct net *net)
+{
+	return mptcp_pernet_sched(mptcp_get_pernet(net));
 }
 
 unsigned int mptcp_add_addr_v6_port_drop_ts(const struct net *net)
@@ -113,23 +118,33 @@ static void mptcp_pernet_set_defaults(struct mptcp_pernet *pernet)
 	pernet->allow_join_initial_addr_port = 1;
 	pernet->stale_loss_cnt = 4;
 	pernet->pm_type = MPTCP_PM_TYPE_KERNEL;
-	strscpy(pernet->scheduler, "default", sizeof(pernet->scheduler));
+
+	RCU_INIT_POINTER(pernet->scheduler, &mptcp_sched_default);
+
 	strscpy(pernet->path_manager, "kernel", sizeof(pernet->path_manager));
 	pernet->add_addr_v6_port_drop_ts = 1;
 }
 
 #ifdef CONFIG_SYSCTL
-static int mptcp_set_scheduler(char *scheduler, const char *name)
+static int mptcp_set_scheduler(struct mptcp_pernet *pernet, const char *name)
 {
-	struct mptcp_sched_ops *sched;
+	struct mptcp_sched_ops *sched, *prev;
 	int ret = 0;
 
 	rcu_read_lock();
 	sched = mptcp_sched_find(name);
-	if (sched)
-		strscpy(scheduler, name, MPTCP_SCHED_NAME_MAX);
-	else
+	if (sched) {
+		if (bpf_try_module_get(sched, sched->owner)) {
+			prev = unrcu_pointer(xchg(&pernet->scheduler,
+						  RCU_INITIALIZER(sched)));
+			if (prev)
+				bpf_module_put(prev, prev->owner);
+		} else {
+			ret = -EBUSY;
+		}
+	} else {
 		ret = -ENOENT;
+	}
 	rcu_read_unlock();
 
 	return ret;
@@ -138,7 +153,9 @@ static int mptcp_set_scheduler(char *scheduler, const char *name)
 static int proc_scheduler(const struct ctl_table *ctl, int write,
 			  void *buffer, size_t *lenp, loff_t *ppos)
 {
-	char (*scheduler)[MPTCP_SCHED_NAME_MAX] = ctl->data;
+	struct mptcp_pernet *pernet = container_of(ctl->data,
+						   struct mptcp_pernet,
+						   scheduler);
 	char val[MPTCP_SCHED_NAME_MAX];
 	struct ctl_table tbl = {
 		.data = val,
@@ -146,11 +163,13 @@ static int proc_scheduler(const struct ctl_table *ctl, int write,
 	};
 	int ret;
 
-	strscpy(val, *scheduler, MPTCP_SCHED_NAME_MAX);
+	rcu_read_lock();
+	strscpy(val, mptcp_pernet_sched(pernet)->name, MPTCP_SCHED_NAME_MAX);
+	rcu_read_unlock();
 
 	ret = proc_dostring(&tbl, write, buffer, lenp, ppos);
 	if (write && ret == 0)
-		ret = mptcp_set_scheduler(*scheduler, val);
+		ret = mptcp_set_scheduler(pernet, val);
 
 	return ret;
 }
@@ -577,8 +596,12 @@ static int __net_init mptcp_net_init(struct net *net)
 static void __net_exit mptcp_net_exit(struct net *net)
 {
 	struct mptcp_pernet *pernet = mptcp_get_pernet(net);
+	struct mptcp_sched_ops *sched;
 
 	mptcp_pernet_del_table(pernet);
+
+	sched = rcu_dereference_protected(pernet->scheduler, true);
+	bpf_module_put(sched, sched->owner);
 }
 
 static struct pernet_operations mptcp_pernet_ops = {
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 6aa390eaa3d6..0555cf1bab07 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3538,8 +3538,7 @@ static int mptcp_init_sock(struct sock *sk)
 		return -ENOMEM;
 
 	rcu_read_lock();
-	mptcp_init_sched(mptcp_sk(sk),
-			 mptcp_sched_find(mptcp_get_scheduler(net)));
+	mptcp_init_sched(mptcp_sk(sk), mptcp_get_scheduler(net));
 	rcu_read_unlock();
 
 	set_bit(SOCK_CUSTOM_SOCKOPT, &sk->sk_socket->flags);
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index dee231980828..0380932f3983 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -846,7 +846,7 @@ unsigned int mptcp_stale_loss_cnt(const struct net *net);
 unsigned int mptcp_close_timeout(const struct sock *sk);
 int mptcp_get_pm_type(const struct net *net);
 const char *mptcp_get_path_manager(const struct net *net);
-const char *mptcp_get_scheduler(const struct net *net);
+struct mptcp_sched_ops *mptcp_get_scheduler(const struct net *net);
 unsigned int mptcp_add_addr_v6_port_drop_ts(const struct net *net);
 
 void mptcp_active_disable(struct sock *sk);
@@ -892,6 +892,9 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
 void mptcp_info2sockaddr(const struct mptcp_addr_info *info,
 			 struct sockaddr_storage *addr,
 			 unsigned short family);
+/* the default scheduler, used as the per-netns default and fallback */
+extern struct mptcp_sched_ops mptcp_sched_default;
+
 struct mptcp_sched_ops *mptcp_sched_find(const char *name);
 int mptcp_validate_scheduler(struct mptcp_sched_ops *sched);
 int mptcp_register_scheduler(struct mptcp_sched_ops *sched);
diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
index 4b5b0ae29025..64ed73c24090 100644
--- a/net/mptcp/sched.c
+++ b/net/mptcp/sched.c
@@ -40,7 +40,7 @@ static int mptcp_sched_default_get_retrans(struct mptcp_sock *msk)
 	return 0;
 }
 
-static struct mptcp_sched_ops mptcp_sched_default = {
+struct mptcp_sched_ops mptcp_sched_default = {
 	.get_send	= mptcp_sched_default_get_send,
 	.get_retrans	= mptcp_sched_default_get_retrans,
 	.name		= "default",
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012548;
	b=EULlnOT0Ip+51LzCm3lT0gfIz6FIklWsCyfJ0cmKhgJS/NOvdjyT87/93YvyJ7Sttm3O
	 9wKhi/alD/59DioaAdDnB2pd92FeFWKzLM0PqTAzx9hqLsk1DWkjrJFu1pj90uqkmiKTQ
	 tb9F4IMVTMgceTtQFGbOheZqrE0SjgbomiOGjWusPbrkb3X28Hm2rziAa1B+fhOg5fEM/
	 7UvIiJkyBZR0EaZUH8NHtdntQR+KuBQD3xkwsICXELS07SW2G947hK7dCM4iqeI2uz9+x
	 PhzujT2AEDtXMlsObn6RNMC+B4pwi26y+tibzYy3Mz5tKM5VVqwJWIkqDAXomIdtTWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012548;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xglexBPzh6LK2Msiar9Oq9Nfo3Qjfc7yM9wwWRr0NsU=;
	b=Z9vj5zrVULUdcsbTLJpgJn3yl9l5P4jbuA1ZEHzB8feHHiVv8Pf82O+ex81xJ20yaukq
	 AVUKlnKYDUy3QQhWNT/zxoD9dU14wk9grj4V2Zcbql+yprPdnvzYx0q5YGKooUtkx4HvC
	 oZBEqBytI+ypWYMkJz8yFobE2NyfzPgvRQAApimTXVXMqwr0L4kFsm/rGSXtsknLuiSfN
	 SP7luk1R/FHt6Z9+gu7tUdh2/iZ6MK8DOhfkBvGNzhgJKsXHv29srBxB8cnjXUxbE2Fbc
	 Cw1jMN27FpOD2FBAQdXr18wSyIQ/DKVWaRrZm1k270UML4g58Ojdu5CjSkMVxhw+qhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AWWGQCi9;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BC7606A333
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 07:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BC7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AWWGQCi9
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=C26Uc6V4QNAsBsvzRBXDlFPIeuCemDylthmS7zXlvUY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798012545; v=1; x=1798617345;
 b=AWWGQCi93Yu15Sz0Jlie08xavRSrkCq02CqQBquzGiPiuKUCq+7qpVsndhMlLN/D5EEkCVVC
 1qfZRzJGNu8gqBc3Ir/3vDVTH6rk4jqYaaKazGBOtScxpMYjB8eAihI0GBDcUWa+xRsR/RkUYAq
 ww8Q72XUvfCQpBW5Odrh0U4c=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 52f0f0b680e2720c;
	Wed, 23 Dec 2026 07:55:45 +0000
X-Mizu-Trace-ID: 52f0f0b680e2720c
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 1/2] mptcp: sched: fallback to the default scheduler
Date: Wed, 23 Dec 2026 15:55:39 +0800
Message-ID: <20261223075540.102789-2-gang.yan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223075540.102789-1-gang.yan@linux.dev>
References: <20261223075540.102789-1-gang.yan@linux.dev>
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

mptcp_init_sched() returns -EBUSY when the module reference on the
selected scheduler cannot be taken.  The scheduler is looked up without
taking a reference on it, and the reference is taken later in
mptcp_init_sched(): in between, a concurrent unregistration of a BPF
struct_ops scheduler can drop the last reference on it, making a plain
socket() fail with -EBUSY.

Fall back to the default scheduler instead, warning as done for the
path manager in mptcp_pm_ops_init() -- taking a reference on the
fallback as well, since mptcp_release_sched() puts it
unconditionally.  The helper cannot fail anymore: make it void.

Fixes: 1730b2b2c5a5 ("mptcp: add sched in mptcp_sock")
Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 net/mptcp/protocol.c |  7 ++-----
 net/mptcp/protocol.h |  4 ++--
 net/mptcp/sched.c    | 14 ++++++++------
 3 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..30a2c51191e8 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3495,7 +3495,6 @@ static void mptcp_ca_reset(struct sock *sk)
 static int mptcp_init_sock(struct sock *sk)
 {
 	struct net *net = sock_net(sk);
-	int ret;
 
 	__mptcp_init_sock(sk);
 
@@ -3506,11 +3505,9 @@ static int mptcp_init_sock(struct sock *sk)
 		return -ENOMEM;
 
 	rcu_read_lock();
-	ret = mptcp_init_sched(mptcp_sk(sk),
-			       mptcp_sched_find(mptcp_get_scheduler(net)));
+	mptcp_init_sched(mptcp_sk(sk),
+			 mptcp_sched_find(mptcp_get_scheduler(net)));
 	rcu_read_unlock();
-	if (ret)
-		return ret;
 
 	set_bit(SOCK_CUSTOM_SOCKOPT, &sk->sk_socket->flags);
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..f9853860ed60 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -894,8 +894,8 @@ int mptcp_validate_scheduler(struct mptcp_sched_ops *sched);
 int mptcp_register_scheduler(struct mptcp_sched_ops *sched);
 void mptcp_unregister_scheduler(struct mptcp_sched_ops *sched);
 void mptcp_sched_init(void);
-int mptcp_init_sched(struct mptcp_sock *msk,
-		     struct mptcp_sched_ops *sched);
+void mptcp_init_sched(struct mptcp_sock *msk,
+		      struct mptcp_sched_ops *sched);
 void mptcp_release_sched(struct mptcp_sock *msk);
 void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,
 				 bool scheduled);
diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
index 1e59072d478c..4b5b0ae29025 100644
--- a/net/mptcp/sched.c
+++ b/net/mptcp/sched.c
@@ -127,22 +127,24 @@ void mptcp_sched_init(void)
 	mptcp_register_scheduler(&mptcp_sched_default);
 }
 
-int mptcp_init_sched(struct mptcp_sock *msk,
-		     struct mptcp_sched_ops *sched)
+void mptcp_init_sched(struct mptcp_sock *msk,
+		      struct mptcp_sched_ops *sched)
 {
 	if (!sched)
 		sched = &mptcp_sched_default;
 
-	if (!bpf_try_module_get(sched, sched->owner))
-		return -EBUSY;
+	if (!bpf_try_module_get(sched, sched->owner)) {
+		pr_warn_ratelimited("sched %s fails, fallback to default sched\n",
+				    sched->name);
+		sched = &mptcp_sched_default;
+		bpf_try_module_get(sched, sched->owner);
+	}
 
 	msk->sched = sched;
 	if (msk->sched->init)
 		msk->sched->init(msk);
 
 	pr_debug("sched=%s\n", msk->sched->name);
-
-	return 0;
 }
 
 void mptcp_release_sched(struct mptcp_sock *msk)
-- 
2.43.0


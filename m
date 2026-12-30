Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643650;
	b=OblN5YF3DutSeUIORfMjkfNiSHFeZ5wTqmAGo+1T+6dmdmsjGywV8IAyFLlIwyGhMMPb
	 DE2em+dXU+MLSJ8gAe5YPCy/c3cjUzHyFcyX2dZgBM6Z+/Lslq6miVRRmNrdAXnlGm2Of
	 Tw/L0OtiEscfGFNGVdTJChQDoDKBP1+a5hnLlCF5rHr9+S9BifvF+VbIypULqiEAOX36G
	 kA6igZqVfywbjN4LWDV/ODqj97VFGPm33sVEmOUNHg0yldqYUic9tmR9vw7xfVSQS79gs
	 hgjyjo/ypbNj8hQBmJDJ7p7Qyvfv0KLXyZ1fhws5S8S+UhToyths+T/6fn60jRfR8pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643650;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NU3ZL+GRfQidl5AAX3FsJEPZLWjAahcLOVtx+hBZsso=;
	b=Wl5YNPinSL5PZysl05LI5Wn5onYP0BCsdcSetjU2zJ1oR330x3BYylOBUht5PvsXLGZa
	 mmS1KzCeOUx8fTgcPKuDwIZWPhRO45cKpTW2CYPyn4QDXs/0ZFrt0jTbDWQAY+bhuVk3s
	 kF1u7IFnCPp+g9oA15gomkNHn/pwOCQ5C8/PRLHyTs0zOm6v9Ezj8Cuz+M6DYX6xvOUdy
	 N4FU92MOG5A3T52mRuxOwuxEuJpaPE54gREIjK9ct6mCcQZer2rucMDwB5cbOfWd70gbW
	 N7CpbNl5tHbD8z2nDSW1KCfYCofLCAJNhkGzaPsgEg9Xz+Y1WOcsVCGbGUnqycP4T7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gs6L3ch9;
	arc=none smtp.remote-ip=91.218.175.189
Received: from out-189.mta0.migadu.com (out-189.mta0.migadu.com [91.218.175.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CA2606A687
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 15:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CA2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gs6L3ch9
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=sqMlxOMFyk6dCQ0bZ6XqfmBX/MN5td8rdc4gzE2/K24=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798643646; v=1; x=1799248446;
 b=gs6L3ch9stHAK3kN2YLc92XlkZL1yUM2oViUqcJD42rmh/dUHEsKRxe54aTXC1FnrDHKiIXe
 fhtRjyMqRdw63AyqArPbRIgACFBhygoRTj10XamMHFbnqIygWaEy4txNNgyghSlSpO3fUcbBeZ8
 PcP1OnbK0/4OFHS+nKp5CaQA=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e56d1d32000afa36;
	Wed, 30 Dec 2026 15:14:06 +0000
X-Mizu-Trace-ID: e56d1d32000afa36
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v2 1/3] mptcp: sched: fallback to the default scheduler
Date: Wed, 30 Dec 2026 23:13:56 +0800
Message-ID: <20261230151358.573405-2-gang.yan@linux.dev>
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

mptcp_init_sched() returns -EBUSY when the module reference on the
selected scheduler cannot be taken.  The scheduler is looked up without
taking a reference on it, and the reference is taken later in
mptcp_init_sched(): in between, a concurrent unregistration of a BPF
struct_ops scheduler can drop the last reference on it, making a plain
socket() fail with -EBUSY.

The same race can affect accepted connections. mptcp_sk_clone_init()
calls mptcp_init_sched() as well, but ignores the error: the new msk
then keeps the scheduler of the listener, copied by sk_clone_lock(),
without a reference on it. If the listener releases the last reference
on the scheduler at the same time, the scheduler can be freed while it
is still used by the new msk.

Fall back to the default scheduler instead, warning as done for the
path manager in mptcp_pm_ops_init() -- taking a reference on the
fallback as well, since mptcp_release_sched() puts it
unconditionally.  The helper cannot fail anymore: make it void.

Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 net/mptcp/protocol.c |  7 ++-----
 net/mptcp/protocol.h |  4 ++--
 net/mptcp/sched.c    | 14 ++++++++------
 3 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index af757fec53a2..6aa390eaa3d6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3528,7 +3528,6 @@ static void mptcp_ca_reset(struct sock *sk)
 static int mptcp_init_sock(struct sock *sk)
 {
 	struct net *net = sock_net(sk);
-	int ret;
 
 	__mptcp_init_sock(sk);
 
@@ -3539,11 +3538,9 @@ static int mptcp_init_sock(struct sock *sk)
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
index 9b0abbc6ad4c..dee231980828 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -897,8 +897,8 @@ int mptcp_validate_scheduler(struct mptcp_sched_ops *sched);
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


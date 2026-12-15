Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358094;
	b=jeJICe1OHrsx4QzyGNqXQiKoDLTzfWOVS9H/DJshuGxNEJphBkkQOawYZ9P1gkE10eNX
	 FU7d0jKW5KkOqSfpr04gOUDPJiBT6QPufMMxMps0EePLpdgf/FxKUJJHtpSgtkSjKSA3j
	 7A1+rartAFoXFmOvWNsYEG76XmZSciHpyi7WVvXs6Zse+2sQGrWtFChPgTLLRBzhiNbcY
	 x1zLxmOhCCnCiuTjD5FHpGA/OvhG6QkPQ4hSRICZ9+UTu7WjIqtunnFm3d4zC2nne9KSG
	 cRRW1r1PIwtvf8xiNJbZIQPMHQMRuvNcKsKWutT829gbqUgB1j9h5dxKVSZ2CL3rMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358094;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z8llj4Xlkp/MKIBb4PDznFHYQ5D8dA3lnFgF37XxUIE=;
	b=RiYk2HodWVsoREMt90abJmn/TybrHckVW7vvXdv9pdvdJZFGYs15VltavOSGGPcbGKwS
	 phrxQbLhHK6vyT8qCKuHda9qcR2PqTMl/ij7W1kaF7PZnqaGV5xwNH6eUMKlla7n1VwKI
	 g7pHFUsG/+kFOXoV/MI2paoHPAI497tm/xcsOxDnq08zqmL3QJ9W3o5h5Vs/PxWdSBvYJ
	 /KUMlk09EfEo/uV2gcQ0TktbBpe4RkQ9V4zCFZ2BQdAO7yrbPQCN6BpaVcsR90qKcZphx
	 cpKb1AaNZxAp3P0YBjUAUluKv4nwQseCvcxWPiEhSoqIn/XX4So3VqcEyZ0JSPz8oRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="maCYM/R5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DA4606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maCYM/R5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390DC1F00936;
	Tue, 15 Dec 2026 18:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358093;
	bh=z8llj4Xlkp/MKIBb4PDznFHYQ5D8dA3lnFgF37XxUIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=maCYM/R5u6Kz++p4ZBrgl6ChuVnLrRYXG1RuhYap4zU9gQA+v3jHfxtfHTb2Ae7OH
	 cnQ80wxQZKHPbDYyIT8Q3swfBZP1ouaCGTPo6h2ime39vU9anSewsaRqM4yA2XHYZA
	 KY2Sw/XBTXB82aMzCBBbqYrtPEbjWXrsZd7QJbIPK1J5Yg2245XxJUl9KyR5Xg6lmP
	 crC4FddzeJRE72zzurd0mQUO5FHUy5ixZo8yGXtLzaRLF02TuA+uxho8oqzQ8dNQlu
	 UQbA0uQ8GwAQdubf/WOa4eU2vo3h2BfuiA+q2tH7mE26/4JiE2FjCL2DYIzGYfIkSk
	 LuRk2KtdEr0eA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 19:08:01 +0100
Subject: [PATCH mptcp-next v3 5/5] mptcp: pm: kernel: avoid
 mptcp_pm_is_userspace checks
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mptcp-reset-mpj-early-v3-5-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2017; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=neWwBuHv4RMcJbjqCedm/rQ7nIgBRSG7HDMw53cTr1M=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVm9iPzZWuuXj9UELlpc2zvgfeVipR4/sl/zIzYdLvb
 k/+D7YvO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACaSvIvhfyg//8Ksqslrz0p/
 1D1YZWs3m2v3p1XruN9NNApgU+uc+oPhf/yVbdmH7yucOWvZdCfR/nfkSsOZ1/86tmfnz9myokX
 EjBEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

It is strange to see them in the kernel code, plus it is more logical
that way: only do in-kernel PM specific for this PM.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new
---
 net/mptcp/pm_kernel.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 9002109f8235..0c88ef566884 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -982,7 +982,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct mptcp_addr_info mpc_addr;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
@@ -1108,7 +1108,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		bool remove_subflow;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1156,7 +1156,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1304,7 +1304,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 
 		if (READ_ONCE(msk->fully_established) &&
-		    !mptcp_pm_is_userspace(msk)) {
+		    mptcp_pm_is_kernel(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1520,7 +1520,7 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0


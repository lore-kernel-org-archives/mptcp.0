Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023992;
	b=KdL1YSaaJ96C7rcyct7wovi5EZCuVcrW1Oc7u6ryHk+dO4wdRLQJkDh/ppc0EsQhCEr4
	 4/a4cW917gclKrUZxq4FfBTeCkVne2bt8n1vIfNNO+vtRaDVvbH0nedF+3YvLwmAb/C53
	 u2YrvYFnuMoJeYPzw4dzHhcbC0wba5C5PFjAnbxWz+f2zPaTWOUWdz8SYC2uae08yYxcW
	 /AUdMFzeNgXgyEL9iL6kO4KL183S4aTTX/mX8ck1mNCkOQkeQ0szxHPrx3TiEblulfuwp
	 X7WCY6m09YKBGMxaUvI+GXWvEy3fN52m++zTfHMUBOAbUqIjVUvDRVleQHQwRwN8xvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023992;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sDTK1WUryw2gfyAlZs6g+vHXF7+k+umnSTyzQCc/iZ4=;
	b=GBXRiCFFMqSomJdWoR1+kuFqsJgsO4qf71lTr8yo/Ha3M1TJR+p2L0H2M+Z4gZmVhvCn
	 QnNz7cLdc/PXY8YUv0k8wcgCOKbRqg3LTOanDvCvdkQPE3Khfeh+zwpEMmfDaCNCUkVt5
	 0bvf8D+BbICo2ehtLlxFa3tASV9jhy4C45QzVrgvV0DNa5LZorBwEONPd5uM2gVjgoxAM
	 324cQjv/Kj6T4lvM+1qOaJhLGIPL7ZulvTEQkVLXQrk8NTwYwvxXEPF7q0Z2ZiPh5qx7A
	 OSFedUFfiEb5M+qnt2iFu3tNWAbWtKbHG2BNK54LLvGwYsl4xzzmAM9gXXjLdYB6i0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmjHb3SV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8E7606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmjHb3SV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C61A1F000D9;
	Wed, 23 Dec 2026 11:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023992;
	bh=sDTK1WUryw2gfyAlZs6g+vHXF7+k+umnSTyzQCc/iZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EmjHb3SV2TWJURASG6J1Znyh2L60BeE8N7X/kN7HVWzCHo9r0pqvHoiT96e3NyjM7
	 xHt5Rm/GxvVVQqkDEUgkzxjaKKYOsnwxpzJtg8cPRweuocz+WrU1S3yGXaqopeJIMq
	 KhBSKJYxuZh4zd3PLHZntAGJmyVWfWHq323drjS2PTVSHL95EgPjv2EllrbhxYvPkf
	 s91QLuWIqsZZ7/mfjM1LXptp3c8edJCHF5oOf1lNKco4eJsS5eRMLYVAe3YAyboQ+8
	 F8iK6npJ8+tv2SR2HBhtrjYFkkjtJfPqSDnqli7DrUKEtUeY07/DHAYwD9d0Ib0QKg
	 SkGPI01EbzgoQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:29 +0100
Subject: [PATCH mptcp-next v7 9/9] mptcp: pm: kernel: avoid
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-9-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2019; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=NDcIFhHGPLtNdNCI6+rCinVHbgzFQvy10kEZcR+Xnmg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V2u9mfyy6GZ59d/vtjVLLwj8OSIt7ObTX77m7tq8Z
 fNDcpfbd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzEcyojw85G67wvBrvPzhU+
 IdDs/L+H8WjB75MfE5eHWubOuZp23puRYbnpDNvL338r/Oj3MI+c82+ls4N+PXvc91da2y0uH2d
 PZgIA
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
index 29dc256cf118..0cc2071cf2d0 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1013,7 +1013,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct mptcp_addr_info mpc_addr;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
@@ -1141,7 +1141,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		bool remove_subflow;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1195,7 +1195,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1349,7 +1349,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 
 		if (READ_ONCE(msk->fully_established) &&
-		    !mptcp_pm_is_userspace(msk)) {
+		    mptcp_pm_is_kernel(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1565,7 +1565,7 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0


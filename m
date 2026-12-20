Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764615;
	b=TWfd4kAYuI3Erruujfj/mzN7/BK6ZQPXTUqx0Q4yV/ifEVubbhT54t8Xosp2dmYeK4Pr
	 vUR/b6xxBt/iHJ5KFE9or9ZUNMCk8Qghvvp/VwwpUS2V9dIQfzChYNtODEmv2IspZF7+o
	 25UusIyU+wtL14SW1URdCg7FE/AMu8KApwOjxNEu6VLSJabJSMQi2oiBQW8QQdm+TsRQg
	 oIpujOS6tIMH+g8hVcgm1YOKAbXfgYQA134wg1x4Rr1sh17fx4GXmsp6St0Dkr/U3DORX
	 /NgW223RNCju77JKT6mzebGURXKekW4cZLaRTZhZYZZPknzCxC2nLj7iZniYOs8orBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764615;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gsq22OpO3emUD2Bv8Bg/iumCW2g9Gneyl22Jp7NIDXY=;
	b=5slHWTUghxR9d+ue1L0OhB78t7RGqlCqUzz9VH1jfd5izPbZLn1hK1U+m65FaeeKUbfA
	 nI56ftYkQfovlEXi/UxUqovXv0u6b72vtZ1HJOpzmuxOb2UjBQSZQPhvKXLCvUXM2Tl8K
	 gDedKZogsg12EsI7OkInaDK2jVS9l9zjF5tOqFPvbnIo6/XtezzJy6YbHuYX89/tX4xCt
	 FxjZagn8Chcj4yOhLvi2BLqEFWabGXmJTn20toi7IERkA+X77zf1hNmhx6WwAO+mUZwM5
	 YYMX1YCO1s1aVtOpM7YX/mJl0+lNP0dNmN2B8kCK7lz/iZBNOuZ9za9Iq0coFHu6UHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii8TMTEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B672606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii8TMTEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA321F000E8;
	Sun, 20 Dec 2026 11:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764614;
	bh=Gsq22OpO3emUD2Bv8Bg/iumCW2g9Gneyl22Jp7NIDXY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ii8TMTELtpL2hwMvfn2AWVT3wrnybOreX1jF1rYDw0Xw/w8XLUuM3IQ0Q/9tXNg1Z
	 F3bN+YiNB757jPIIxCDRWvtbviCzm1fiFUB/rM0YtIXAUYVdCbyabIrH949Eh+KYzO
	 kKxKAn4mmO7hTBZzXwxMeOhbuVy/vF5HX82obSlz+x/4Sxs1a5sSgC+uqx8xRou6oV
	 mKi2rjZaR+uv0TXsDzpbqIKvWYfxqa+GL32V/WoU2+pg5H1g29e4IMsk/SQ97Iq3th
	 Kx1qRhzFrytXiuKP+vsAEILLWNVk0tXCBeaN4nmsgUWhOrwtuBuv90qvLMhxVLXtUE
	 mBBjxRD0x2FuQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 12:02:14 +0100
Subject: [PATCH mptcp-next v5 7/7] mptcp: pm: kernel: avoid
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
Message-Id: <20261220-mptcp-reset-mpj-early-v5-7-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2017; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ImVh+H0n/6MwlYIwRDCEigSB0HSinkegvwIducdhHkQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/5tc9Z12XUm/9iWN3MnLWXW9Kvemh+/uXHbpjvaY
 XvtFUVed5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkxm5Gho6p5w9PyTpdvG4C
 o/Dujo3JjPe4+p2Zikt+LzNbNV2QsYuR4e0rNwbT1d/Mme0fTQnbLnTp56FdUTFv1DlYD00vFq3
 xZQYA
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
index 6fd645785d5c..7cca3f9b137d 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -987,7 +987,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct mptcp_addr_info mpc_addr;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
@@ -1113,7 +1113,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		bool remove_subflow;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1161,7 +1161,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1309,7 +1309,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 
 		if (READ_ONCE(msk->fully_established) &&
-		    !mptcp_pm_is_userspace(msk)) {
+		    mptcp_pm_is_kernel(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1525,7 +1525,7 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0


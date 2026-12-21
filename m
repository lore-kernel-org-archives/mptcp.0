Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877434;
	b=b36ME8owXSBgUBTr48SZBVLli5t3NYIg67msuZ3A6ShuyfLzv0j0PL99/egBxCyxMSFO
	 d6pI1qTqI08Nj8bd7AJeTgVT8Ok5rxIhx2/tisUjPPmmE5BcAZQbRY++6jTSmtLZBy00i
	 E0OPEjqcdrI0EADQspLPjSRof8IVfj/xTacyo8VCn8T76xyNTKVBnNqbbrs666hvyNuy3
	 1h0AAMuwqa8XCiPV/Jn5MkwaxmN94YSRtK1RX7a3qzWzwS9kLsDaSvumQg1YP2cxMswnD
	 H59T7Qk6K0ohij9WQaEAJQJ7m4slaz6fd1a8qW2FVgZ6KyMbCVsI5GQvlLKnxbJ3bPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877434;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HG62fUAPs9UApUjl75VSt6GFaWCNo0dvPXtAtg9jobc=;
	b=n8X+3zuMYtLSlq5gtQB2VbYzCYV87ayJ/pytAf71Mo/B8xQicTNLC5sLO87qVubUEkne
	 MjSzDCBaLUDWg/QEY6f5/2cAM7mS/gIy2MQ5faLTYnVMfEVR2ohu4NwU+LfrXqzYpAtCD
	 F2KhMY6FtjBaezhRuCbe6wA74CwvIRmchHKXFdoh+EB7qcVwItSAeEFBHF0VXyRNfGFyi
	 mRqpqN1MNBvtBEHpdAHqBgWuzqUGs+24cw/wegan1YhgQjIZPdqz3olIK9fZptnKkBZDw
	 x/hU/W5uSQHiyuPfBCG62P76eilUlx2dZYQr3yOgqv1+HMD9Ys2tg0Q42wkOlDCFEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZY4BspG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5D3607145A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZY4BspG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F72C1F000D9;
	Mon, 21 Dec 2026 18:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877434;
	bh=HG62fUAPs9UApUjl75VSt6GFaWCNo0dvPXtAtg9jobc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DZY4BspG9s47yBWAp1a+1LSGh4ue30aIj61GsPdqrxX631JKOU2z4g325B2czV3tO
	 RJj/w/gE/eaH/COWEtq2UpzKltz7HvG3iO0FwgNlAx37wtonSZX47SCOdTlcEOYv92
	 36ZKc84TFloGPPxtBiqlO3TDhqdpSZh3rb7b7jgOE6fjS8nSlC7YUxzjXKB74uztIf
	 Vh9cV5MaLpBi62Y+rxuuSHHvAWYiJElFSIav1HN0HNkMqSfDHlVx233giY+EdftnaR
	 QTEXdFuXNOiB1yG1TkW1H55qrcMeuuTF2UTsY+uSxBO7m24XfNhw+DxzB9pwZ4Oy/9
	 vWIbYim2pGYqA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 19:23:36 +0100
Subject: [PATCH mptcp-next v6 8/8] mptcp: pm: kernel: avoid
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
Message-Id: <20261221-mptcp-reset-mpj-early-v6-8-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2017; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=EFwjdDUUFC5R3XHKAzykUpOvInPgPWFOtScy+SncZpg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI189a/f22Uum5SzJ9jnSudNCuLTy3+uHDS+s8qfmyzt
 xme7bXI7ShlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZhIMBsjw07LzSsV3h+8vMUo
 rMPqQEYP99UMNul7JsIPo+I1ZlyamcTI0LDe8MTa5wdcJ79pOq/C0Mw0W6NBzvbepZ3ePRJanTN
 beQE=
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
index caed4bcdfc3c..5fc05718c108 100644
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
@@ -1166,7 +1166,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1319,7 +1319,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 
 		if (READ_ONCE(msk->fully_established) &&
-		    !mptcp_pm_is_userspace(msk)) {
+		    mptcp_pm_is_kernel(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1535,7 +1535,7 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0


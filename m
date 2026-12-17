Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505726;
	b=uyUwsZSOe/63BZ7EsjkLNCO+Z4z4qQB4fyp5BCAqDLjku1vDpAPsMTcFiQ4qZ2F4KUte
	 /m4b3MTatf3PEtteLFmg5ASl28Hg/pZW3cUj4FWJ7SGYTwA0EgnRIX7BKil+OC8LzZkZt
	 ncSFb0L7uSy/XUd//Z4ZUlK4Z35FkXSDFHPaSf/3hw10lupAwPsrKXvOx2u+6Nlw0xc8O
	 Dnv0vu/CqE59GbbLgYUR8qUnoZsg+JteuHYypOBEMrRAYx5Z/w24SbVxGDJiPWD/CjI5O
	 9BJUMWQGCJXLIyJchdBcgOV5tbPijyC0zdX6UKCmGte5h+OSmtDAnGQVJRTmTyoFJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505726;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nbOrUjaxlic0J59pRLZdc85r06XlTAGO+Aw+LGST7t0=;
	b=WQd/Iex0KWEUkZwWnbYKM/M/TMlTuKATt5ScwO+p9NH4G1bY/TI/U3Ma94B9MBbHEujF
	 ju/F/Lm9Mwfzv0D6LGCNTytMqcErFh/sMDgBAzL/zHc0VuwLun5rkRxJ4cbp4ULGBHCOt
	 ECEDgkWRo7tR0aAfD53qTFfap83TQ0GqU4+PGnqHItoE/KUnzj+ZGjBQkxB17c1QqnFaL
	 q6Pr41c5ZWOeIrMdLHlAOMZyocXphgARClF6+xV12n52Us0mjVz9zJhTUee9KJXCmXvN8
	 TKCxCBFJ4t4JELyxvUEOrFkpdHbfZXzl2RpUtu7wK9r0wdDOznigVOKmykFfVzg1opg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWRItb6J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FE5606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWRItb6J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFEF71F01569;
	Thu, 17 Dec 2026 11:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505725;
	bh=nbOrUjaxlic0J59pRLZdc85r06XlTAGO+Aw+LGST7t0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PWRItb6J3TZVvvrcMtcAKaKOkNpZ+E0Xwv8uIJVP2lmk1X7CwZX3FVQQZZnX6iMmT
	 xSHDkf/Jg7AwWnfOsmOtsawDz9/KMxOoiw0xsc0p9H4owFkDFfbiXAbHE66SOEOzK3
	 vjx4oZyxPggQAPi0TLlQUAGVmQIE3KJBIOgNjLkVZQy47WONjLYh8afYUtGHu40eHO
	 PQUIXGu5OQKw7rnvlXc0tBH8saj6I2meBoJpWZ+/8rkgf9oV3StMRPmLgwxyw1QOgG
	 ZvzQdzdD88dG3Hsn11w44bhDfx4ah3lxyZ6XdJCZujs0kLI/2XMJesDejL+xGCCxdZ
	 EFjHg8K9sY0Fw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 17 Dec 2026 12:08:29 +0100
Subject: [PATCH mptcp-next v4 5/6] mptcp: pm: kernel: skip not fully
 established msk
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
Message-Id: <20261217-mptcp-reset-mpj-early-v4-5-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3359; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=M6YzwIL0xrJEsh+UGRMMc2DDSuj7d1RfJDy+8y+GphA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVD21709z8d6548L1ir1TJmQLv3r8yLpHeef/AxHUKG
 gZr7K9Xd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEykaxEjw4u89PyJ9TwrF5yc
 +WDRD5OG21OyvM99mvvc0cm9uJFtcyHD//JPU2pPh91k+qWTwf4y1XujScL6zfpTuVykt67ePIl
 /HTsA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When iterating over each MPTCP connection after having removed MPTCP
endpoints, or changed their flags, there is no need to operate on
connections that are not fully established: not ready yet, or after a
fallback to TCP.

We can then safely skip those, as it was already done when adding new
endpoints.

When removing the ID 0 endpoint, the initial subflow of a connection not
fully established yet is then no longer closed, but such connections are
usually not in this state for long.

Note that the connection state is not checked: it might still be
interesting to do some signalling while the connection is half closed.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v4:
 - Mention the ID 0 endpoint removal case. (Paolo)
 - Note (Sashiko, Clashiko): the same applies to an ADD_ADDR received
   out of order before, and to the lockless check done without barrier:
   this window can only be slightly extended, as when adding endpoints.
   Not worth an extra lock.
v3:
 - Keep the fully_established check when adding endpoints: the
   mpc_endpoint_id still needs to be updated for half closed
   connections. (Clashiko)
 - Reword the title and the commit message accordingly. (Clashiko)
 - Note: as when adding endpoints, the changes done during the short
   window before a connection is fully established are not applied to
   it, even later on: rare, and only for this connection.
v2: don't check the connection state, except for new subflow/ADD_ADDR.
---
 net/mptcp/pm_kernel.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 47c6ccb0a29e..9002109f8235 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1107,7 +1107,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		bool remove_subflow;
 
-		if (mptcp_pm_is_userspace(msk))
+		if (!READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1153,7 +1154,9 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		struct mptcp_addr_info anno_addr;
 		bool announced;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) ||
+		    !READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1300,7 +1303,8 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (!mptcp_pm_is_userspace(msk)) {
+		if (READ_ONCE(msk->fully_established) &&
+		    !mptcp_pm_is_userspace(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1514,7 +1518,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) ||
+		    !READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0


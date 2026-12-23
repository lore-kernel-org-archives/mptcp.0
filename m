Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023990;
	b=FkZR0+yZGrOklcVBmOmUOswT5OCydU2/GjsYQa37Xri6M00IdzI9KaW1AkO8bSaAFA1x
	 jPVLCuXp08nj/dAqSjeA9tMrT+FstMuflgQwHWCkDoZXOSxZhISgld3ainlw9EPXb9asF
	 fRcI+irennXwqfes7GuHycQXTA+nTuJUiszC94nbK027omOKlggDxXUUQKUIXFJ490ojA
	 hU1Ne/nQH+MEHuu4vv6iiIXY3eNqAHbAF59lvTDSBWNjDlTR7vDnsDfcZhpi2q3YESyjQ
	 TvfRvD1QlFuy4XAwtEKZ3/BWPract+tyTF16ssjqsLORx9In6OzRSHIvtBkoOiW/Wrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023990;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kqn4e+mnDRzxlZlm1xeSNN5XeWchFvKwcgGhzvRzbFE=;
	b=4VCpOHF8oIwohYjhVu0M/ZyujC53WWPwH2reHZHq7YjfSO5r/spQRoy0HZjvm4rsjXMy
	 Ej5DTXZpoj/XeqSo4xJUVY5f/dP/0EiPusgweVvBTu3vOWmTL7bG6uYPpU/MPX4HflqSG
	 wCrBmn/CzU8jWhOp7MLy7of6M3jlUNf8kgtOHnM9KK6Qo1VEHKnzr8ntKfzLTMy/HMwwS
	 gPb0Cwmq3syyjCFoHqVdreI9qiwXsx6LGxJhzu+3ROAYeoXP4nAmwrADvayRS+sF7Wl68
	 JMBc+WPLVoLpwF5+nkEgA0J1FCrHqX9qrshdsEbfzvfOvYJBa0nK6GeBFNvYzzKm8fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5nccsL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED8606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5nccsL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386551F000DC;
	Wed, 23 Dec 2026 11:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023990;
	bh=kqn4e+mnDRzxlZlm1xeSNN5XeWchFvKwcgGhzvRzbFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=E5nccsL39ok3aIJC8dCt+NZbxhB81d6cGGT96J5nyjQmEPDg8K8wJjbOsMi0rqm7Q
	 SQTaxpfLAhaAiM4Y/TQvbzlTi26pzQgCu7OqV1+nU8vmNq1D75AXU1R97NJb5k1rwO
	 e2Qe0aZEk49Icv8Bm0xWEolQRK3mcTa5jq13PRwqQ5etrraotUJXFwUXJvBmeTJW9d
	 CzA2GOKTCkrO9VC/9CUEg2Kr0lSk/yhkTTnz78D5gHRJKH6ydIJD2mORIZTuAf5awF
	 XOICtoRdsZbQ122/yqxbRIkL/rRFsyKEJXZCkbgTk5bzg4h9TdQ39axzMwPXTc1Bah
	 RRlh7LLN4I2lw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:27 +0100
Subject: [PATCH mptcp-next v7 7/9] mptcp: pm: kernel: skip not fully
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-7-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4996; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=wQgvivwtG/IVmbNMzJ34T8fWAMCsYnoS54V+MfhyLrA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V2tOm7g3WkCt/9rzvp0rezhbeyqlniWlBRWmWF76U
 SFbcDOuo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKZQgz/bHvEHxlc9Zey/Ft3
 OuSSTItF+4nEppyXJxc+Ur25yUTqECNDB9eM+qJTn8v7+d9433+g6HovSyzvyqI9fDff/k+/udq
 PFwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When iterating over each MPTCP connection after having removed MPTCP
endpoints, or changed their flags, there is no need to operate on
connections that are not fully established: not ready yet, or after a
fallback to TCP.

We can then safely skip those, as it was already done when adding new
endpoints: no endpoints are marked as used before the connection is
fully established. After a fallback, a pending ADD_ADDR retransmission
is then no longer cancelled when removing the endpoint, but it is now
stopped by its timer in this case.

When removing the ID 0 endpoint, the initial subflow of a connection not
fully established yet is then no longer closed, nor later. Such
connections are usually fully established once data have been exchanged.
After a fallback, the connection is no longer closed either when
removing the ID 0 endpoint, or the one used by the initial subflow, as
with plain TCP connections.

Note that the connection state is not checked: it might still be
interesting to do some signalling while the connection is half closed.

This check is lockless, without memory barrier, as when adding new
endpoints. That's OK in practice: a connection becoming fully
established at the same time only looks at the endpoints later on, from
the worker, so once they have been modified.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7:
 - Commit message: the pending ADD_ADDR after a fallback is now handled
   by the new patch 2. (Clashiko)
 - Note (Clashiko): same as before for the lockless check without memory
   barrier: only for a connection becoming fully established at the same
   time, harmless, and not worth an extra barrier or lock.
v6:
 - Commit message: why the lockless check, without memory barrier, is
   OK. (Clashiko)
 - Note (Sashiko): the case of a disconnect just after this check is
   handled by the next patch.
v5:
 - Commit message: no endpoints marked as used before being fully
   established (thanks to the new patch 1), the ID 0 removal is not
   done later, and the pending ADD_ADDR after a fallback. (Clashiko)
 - Note (Clashiko): same as in v4 for the lockless check.
 - Commit message: after a fallback, the connection is no longer closed
   when removing the ID 0 endpoint, and the ADD_ADDR timer is only
   stopped at the close.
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
index 939225eb8aed..3c8659043415 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1139,7 +1139,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		bool remove_subflow;
 
-		if (mptcp_pm_is_userspace(msk))
+		if (!READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1185,7 +1186,9 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		struct mptcp_addr_info anno_addr;
 		bool announced;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) ||
+		    !READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1333,7 +1336,8 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (!mptcp_pm_is_userspace(msk)) {
+		if (READ_ONCE(msk->fully_established) &&
+		    !mptcp_pm_is_userspace(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1547,7 +1551,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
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


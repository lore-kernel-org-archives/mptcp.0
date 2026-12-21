Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877432;
	b=WWiSeGHG+IDmFQB0NKFNbfMVkiitkS0Ekv4I8MMEzpGT5dQJtHLFqtNEprOfPpHXbTlq
	 Nv+b6d95hud4sfLpmc1TgYEP54QT8Qfp4ck74+3J4mhnnGZxxtOr6Mc5SvW4GoNQG4Aej
	 +4ICIfam6MEEIzuNZhAXd0aDpmYWmqPD6ZuWjByMBktbemx70hrcurhG9OWZrwBii0EBB
	 KG9fH/7jv9ZaE0AKBYsEDombclXA/0O07/s6cypgNwK5nh0dn45ljrD4P4hA8ZKdkyWMX
	 wrVkw7WedcjCBYwmEgWTBUVuiDkBrmiPgQ84ALxXX43afYMB7G3ZsXw5Ms9fuXDfXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877432;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=edtksCPLkg8HqP7RC7vhssJ53LZaErfCcI5ZOjlhQ7s=;
	b=TBOycoWzEVqGpvMC/HH5uI1r/bwzyH4m664vFwvCIbEjQalWhbOVNNEBRXZMm/8E+vPL
	 q/4dyeBv4iVIaZx9eo8VT8omH3Ju1/UqJvuCO4/GnUmG5Hqwi3QKVfP4pM7C5tcbVK8YM
	 GHEmtOPCkxXw686zQpJQIcAaUGX+XYDgI0drIiivOtv3BhPQWbxdKmyPjZL47kFAjO58V
	 bmcSlQKedi/ay7McBa8LPc2vUNRWugYufiCUcAZ/rGiDcvUw967dKsvRkM6le0Zm2p0f8
	 mlmcQ40KwtP6u0xUwFlBT4IQerCe+m5COXsTXKPDW+kyMkyk+3fAxbmusXipnX9wPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJNL8tc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13659606B862
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJNL8tc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342231F000DB;
	Mon, 21 Dec 2026 18:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877431;
	bh=edtksCPLkg8HqP7RC7vhssJ53LZaErfCcI5ZOjlhQ7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nJNL8tc6z3nMe8DJfPjSiohkft8YI6FnIXpcmlFd1E+kwrevHywgHQ3QyFTfdld2m
	 t6nDp+xdKK4Pqez6OewL6supeu//WOXkjDbROma8YdvzTdW5XaqVi/xvZXDtN4OwbB
	 4rDwB3Y/W5kgdJrybEikj0bKppY0HDTPn3zOmZ3Rpxe5oEZrG2uZkunS+2ZiyOj4Mu
	 9UaaHA5Um/Q372Flu+/+jD1Tcj7hDKLLxm+VSp80K+Q5vUkThZEfxj3oYgd6rzRhhf
	 2EzjzHXX3CQ1Qc5cR+9YRiiyQQG4FO6Gq//q/IwEBHqzfh1YqZ6TDAxQmFyvN1K1bb
	 3DHwygUYj4Eww==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 19:23:34 +0100
Subject: [PATCH mptcp-next v6 6/8] mptcp: pm: kernel: skip not fully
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
Message-Id: <20261221-mptcp-reset-mpj-early-v6-6-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4719; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Ug0D9l3uGqL1qFTSrcmN7wEg+lTYscFSqhJMQXelkWg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI189ZZBUjeXnb/c4xH+wWd+/U8b/5ETexqOXHk0lMvs
 9qNadNmdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExEZSbD/1yRW69Da+trJ4v1
 VEnqmnbyTlzGpTv/o/Mv95ICw18+NxgZ3s/xlZroLR23XPbRVq/wW+8ZOeYeXxhodso2PNdpSrc
 tKwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When iterating over each MPTCP connection after having removed MPTCP
endpoints, or changed their flags, there is no need to operate on
connections that are not fully established: not ready yet, or after a
fallback to TCP.

We can then safely skip those, as it was already done when adding new
endpoints: no endpoints are marked as used before the connection is
fully established. After a fallback, a pending ADD_ADDR retransmission
is then no longer cancelled when removing the endpoint, but the ADD_ADDR
cannot be sent anymore, and its timer stops when the connection is
closed.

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
index 1a323659bb8a..2d430f89a2f7 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1112,7 +1112,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		bool remove_subflow;
 
-		if (mptcp_pm_is_userspace(msk))
+		if (!READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1158,7 +1159,9 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		struct mptcp_addr_info anno_addr;
 		bool announced;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) ||
+		    !READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1305,7 +1308,8 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (!mptcp_pm_is_userspace(msk)) {
+		if (READ_ONCE(msk->fully_established) &&
+		    !mptcp_pm_is_userspace(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1519,7 +1523,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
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


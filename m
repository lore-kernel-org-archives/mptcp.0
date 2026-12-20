Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764614;
	b=hkqjO+LtKwLEL6w2GuGR4qDfk69UCbCwdnL7IYiALcbmjxjN/SJfkHC0jt71Au9OOxQA
	 8tJ26Gcw3o16UJVA1E+s6nDFUyBRJ0CjizN1xg7k5LHSF+LjREj2N4BsneX3iVWRNDKO/
	 nQabsB2+Jfd0H5iV0sAwsxKexi2Q3qL7lOy5S+w6dp62WS0eb04nEHhsgPrEfIgVfCnBt
	 H0OatwkhKT3PcFpwo6qAgwq685ys6OV2y1dezHmUtyjx8iJyXM9ONkQa5RDn739+a+dao
	 I9fyHf1hic8O9ivaKUAEQwfQhuJ+Xqc1f5aQ317eM4Ngx3i0uVajwdeWHEeAkJboQLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764614;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QDFQzCEe41GBZ8/jbvr0EU5khTzBTWVCiPnB1APwMk4=;
	b=bGVXcJdwG6VQo0TnAugI5yF5J3/NDoH8gAZcPIc5nAXIYq+2JjyDJNxwkHai2z6XF15D
	 7kiwMKb2yJGPWsyyCUIa+tHw6P8Wry15Lf/Y6oYtJizlxu4VNSCbYB+VtFSMjCaQfwVjt
	 rehfU3NPNkzenFN0H6PJSBplC0JekfifxB+YdDUg/tmV8+kVuc2psR4p48t3OcsphuueW
	 M8b3NNldn8aHnuTtuz7oWMNoz3neCUf8tmXApa2nifWzOO6GyGlONHHUXJjTe357WuYJ4
	 m9MJ1IEZqJl8wXnM36komhpOQx+ORkdTXBDoq+A5XgTEYmVnp4o1eOV7j0Tw9i7EItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OzL0/oM1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1778C606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzL0/oM1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F471F000DB;
	Sun, 20 Dec 2026 11:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764613;
	bh=QDFQzCEe41GBZ8/jbvr0EU5khTzBTWVCiPnB1APwMk4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OzL0/oM1zDrcoHdlHW/CMvQiCEB2dIPwQPbg8HsV4VJXe4dLY6pkMGKw5tDcawi/Q
	 IKPLLDavzOUvzRAHsNvaVCBFQdXCOVVXm8+/2XEkmFeIDEomXcsx6uYo/wrc1NA7nT
	 vgqnLHCLZYUtmpYstlQWEEdD6VYAugugyMPyEmxVTwGXjitKxVNiwdoUNjWCEEnlxu
	 DJQA2pJAkHtKdhnUefNZdUJEHXBfpMA6ZlAxKsT2m9ToCaT+2fNdtsfECMNh4YfdW4
	 uvvxJ0w1OH5hc5C/HUQH0P9NIGSWCx7ujFXtvxWXaIV/3Svq+rldExdOhlLHzWnDZt
	 jtODdFC//QmOA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 12:02:13 +0100
Subject: [PATCH mptcp-next v5 6/7] mptcp: pm: kernel: skip not fully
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
Message-Id: <20261220-mptcp-reset-mpj-early-v5-6-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4271; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=3W+9hQ+2Dusmny+AeWwUo/sqlhqAw+1How3S0dQQJag=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/4x+ei7983RC935h5msnyq4Htma/PZw68Pzx67LH
 TG6N8/MoqOUhUGMi0FWTJFFui0yf+bzKt4SLz8LmDmsTCBDGLg4BWAinksY/vAvUUyYv93k1mb3
 vSw1KWuWv3Ko/qK5xP1F5otk1et35T0Z/udE7fBsNTJIvxc8a6Pn4Xndvb5HApb+3cIfznHnqHm
 VBicA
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

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
index 95810e835b6f..6fd645785d5c 100644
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


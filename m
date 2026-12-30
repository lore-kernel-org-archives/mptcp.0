Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655765;
	b=AITgtzQbqKWizuk6FixflFxrjAmKlBKZ/fFGEQUIHmfSTCu6Q/Tow1MjEwwsYBnoHHBk
	 ALDNcASbD3wC2+jqIAYl8QgwPz+a5UmaOBTEM4brP2PpnCrTwIOHLQ4nrh3qjdBaJC/0O
	 5OSyXGoFThmQb1RwryxERQFS4IemmONUjASl8aActRAiahLNp3b9LD0IDze3XWX4K0ID2
	 0vbZkZtesm0fqSc9FvJ3plngo8SmufDhkQEnBwuONaoYbM3Ou4tgIO77pCWa6DBmlhHoI
	 eGfwJdIHWw101/C5hSaLzaxlOWvBtuUvgGSnRPsVSAEe3rLMeCoQdWJC836VxvBF7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655765;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ajGo5N+ktqJT47kxRKkhf4FUYj8ZlN2vgggVGxCJURg=;
	b=c1h0kIegT1OfF5uDCeMgW5J2jC4YlSjdlPNy8A9Tpo3Q3A0pJKJtKMWdHEoVNzonN7al
	 8g2pRB4pSTThs9jhAe2vBBFD9Oylg3+ZWyo3g9Y4jmAnQP+Gl8nb1h+AEoUFctWwaSbNx
	 og2+k9h8JfpiigbGg2RJc7NBLyLs7PSBQSBepLPgplNeULrVQfotKvWXgCnMXAIfOdpVx
	 eEzU5nKCmgsQI/s4tyZ3jBQPSvmuRPd+NC4kCOn1WjW/lKWbHG5o9zBArDX4FEcyW22In
	 bS4BJqHviyAGgN4KpPtOrR2QZPOoYuQZZbLG8CvR9ASSArq5Qok66ASpU2wtlUHTcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fObIEzrC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B84606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fObIEzrC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16831F00A0A;
	Wed, 30 Dec 2026 18:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655764;
	bh=ajGo5N+ktqJT47kxRKkhf4FUYj8ZlN2vgggVGxCJURg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fObIEzrCoJUARZNXWAIzVPE9YWfC9JJqyR3LL0wJJhtqHibx4w+NG4zwFtHEOduAA
	 t1kVT82p6OkFk3LklhQhCwpTqAqhhfNio+eGABJpAw2K4sazyByNH0fd8V6CjIEWLH
	 hpeyfg5Wyr2AbakJeNAaS0wAF5mUom6De30FcsGEePkBq8Y3BWGrYBvzh/W453hv2f
	 5CHiQ8f1ZYrvEMg7BPnf700pWznCITO2FW4DjO6bo5rLYpTj7DsdWJBfnK7S4RADqB
	 DAsEJoLfHB+FDESB/IFlEw5v3fUflPANPR58bT4kpX48CZhUlJymbe0zBFFNXIBQD1
	 SXMkAQQRRS1FA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:36 +0100
Subject: [PATCH mptcp-next v9 07/13] mptcp: pm: kernel: no cmd after a
 disconnect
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-7-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7654; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=rTONGjHB+UmT4+gKbK7DbdLsOlxsjffsMf0HoUYj+nE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/dk1WTT4A77d/1ti5z3z7uOwGu9pG9Qe57i9zJwx2
 W3HxPibHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABN5NYvhvxvT3Ypc9lathIL1
 91+v4XX18HIQF1GWSC2NtzGa73/Mn5Hhwo/vSxgefnH7wiBW2BOtrruCo/rr92/RJTIcjkVuMry
 MAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When endpoints are modified, a connection can be disconnected by its
application while the in-kernel PM is waiting for its lock. If this
socket is then reused, the change was applied to the next connection,
even if it was not for this one:

- Endpoint removed: an RM_ADDR was sent with the next connection. When
  it is for the ID 0, the peer closes the initial subflow, and this
  connection cannot continue without other ones.

- 'fullmesh' flag changed: the initial subflow of the next connection
  could be closed, even while it was being established.

- Endpoint added: it could be linked to the initial subflow of the next
  connection, even if this one uses another address. This subflow was
  then closed when removing this endpoint.

- If the next connection uses another PM, its counters could be modified
  too, with a warning in __mark_subflow_endp_available().

Once the lock is held, check that it is still the same connection,
thanks to its token, with the same type of PM. This is done by a new
helper, used by all the loops. The address of the initial subflow can
also change with the connection: it is now read after these checks.

This race has been found by AI code review agents (Sashiko, Clashiko).
It has been reproduced for each case, by adding a delay before taking
the lock, with an application calling connect(AF_UNSPEC), then connect()
again with the same socket. For example, with Packetdrill, the RM_ADDR
was seen in the 3rd ACK of the next connection:

  script packet:  1.043428 . 1:1(0) ack 1 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4>
  actual packet:  1.043356 . 1:1(0) ack 1 win 1050 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4,remove_address address_id:[0]>

Note for the backports: the flags are changed in mptcp_nl_set_flags() in
v6.12 and older, and this code is in pm_netlink.c in v6.6 and older.

Fixes: b29fcfb54cd7 ("mptcp: full disconnect implementation")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9:
 - Moved before the patches without a Fixes tag: this fix no longer
   depends on "mptcp: pm: kernel: skip not fully established msk".
 - Also check the type of PM with the lock: in theory, it could have been
   read before the token. (Sashiko)
 - Note: the lock is now also taken for the connections not using the
   address linked to the removed ID 0. Same as with the other commands,
   and it is needed to check the address of the right connection.
 - Note: in theory, the socket could be reused just before reading its
   token here. This is the same as for a new connection created at the
   same time: the change is then applied to it.
 - Note (Clashiko): the same race with the userspace PM is fixed by
   "mptcp: pm: userspace: no cmd after a disconnect", in another series.
 - Commit message: flushing the endpoints no longer has an impact on the
   next connection, because mpc_endpoint_id is now reset on disconnect,
   thanks to a fix already in the tree. (Clashiko)
v8:
 - Use a helper in all the loops: the next connection could also be
   impacted when flushing, adding, or modifying endpoints. (Clashiko)
 - Also check the type of PM there: "avoid mptcp_pm_is_userspace checks"
   is no longer needed. (Clashiko)
 - Ignore a destroyed token. (Sashiko)
 - Not handled (Clashiko): a connection can be skipped if the list is
   modified at the same time, or a reused socket be visited again for
   its new connection: pre-existing, best effort.
 - Not handled (Clashiko): the type and the ops of the PM could differ
   if the sysctls are modified at the same time: pre-existing, needs
   root.
v7: also skip the next connection if it is already established, by
    checking the token. (Clashiko)
v6: new, for an issue spotted by Sashiko, while reviewing the previous
    patch.
---
 net/mptcp/pm_kernel.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 427c5867df62..e6fbf1e0d93b 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1014,6 +1014,23 @@ static bool mptcp_pm_nl_too_early(struct mptcp_sock *msk)
 	return too_early;
 }
 
+/* Only if not disconnected in the meantime: not for the next connection */
+static bool mptcp_pm_nl_lock_sock(struct mptcp_sock *msk)
+{
+	struct sock *sk = (struct sock *)msk;
+	u32 token = READ_ONCE(msk->token);
+
+	if (!mptcp_pm_is_kernel(msk))
+		return false;
+
+	lock_sock(sk);
+	if (token && token == msk->token && mptcp_pm_is_kernel(msk))
+		return true;
+
+	release_sock(sk);
+	return false;
+}
+
 static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 					       struct mptcp_addr_info *addr)
 {
@@ -1024,14 +1041,13 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		struct mptcp_addr_info mpc_addr;
 
-		if (mptcp_pm_is_userspace(msk) || __mptcp_check_fallback(msk))
+		if (__mptcp_check_fallback(msk) || !mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
 		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
 		mpc_addr.port = 0; /* entries for ID0 don't have a port */
 
-		lock_sock(sk);
 		if (mptcp_pm_nl_too_early(msk))
 			goto unlock;
 
@@ -1154,10 +1170,9 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		bool remove_subflow;
 
-		if (mptcp_pm_is_userspace(msk))
+		if (!mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
-		lock_sock(sk);
 		remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
 		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
 					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));
@@ -1200,14 +1215,13 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		struct mptcp_addr_info anno_addr;
 		bool announced;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) || !mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
 		if (!mptcp_addresses_equal(&msk_local, addr, addr->port))
-			goto next;
+			goto unlock;
 
-		lock_sock(sk);
 		/* Drop a possibly pending ADD_ADDR for this address. */
 		anno_addr = msk_local;
 		anno_addr.port = 0;
@@ -1219,6 +1233,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		mptcp_pm_rm_subflow(msk, &list);
 		__mark_subflow_endp_available(msk, 0);
 		spin_unlock_bh(&msk->pm.lock);
+unlock:
 		release_sock(sk);
 
 next:
@@ -1348,8 +1363,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (!mptcp_pm_is_userspace(msk)) {
-			lock_sock(sk);
+		if (mptcp_pm_nl_lock_sock(msk)) {
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
 		}
@@ -1562,10 +1576,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) || !mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
-		lock_sock(sk);
 		if (changed & MPTCP_PM_ADDR_FLAG_BACKUP)
 			mptcp_pm_mp_prio_send_ack(msk, &local->addr, NULL, bkup);
 		/* Subflows will only be recreated if the SUBFLOW flag is set */

-- 
2.55.0


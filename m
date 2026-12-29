Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546453;
	b=t/FCgvP8NiPV3FlpHX+0EAXodT/htYlpMKITT12Bs0K/7iCxHo2qxwSdBN38Ap0hvzN+
	 LkPGv+kJhvtLOPad6x8E58ZYSwIGa6RaViNqP7fPpvgPmdjf+97TsM8RjKvCQxookm6a3
	 w6/jfKxxuAm8P0HGhLVLPVzV0/Wt2MZ4v0+dFBBzU9O67MbqIU7Qrm0yMsC9uJUo7dfs7
	 zLkz5hAeuRbyNSLokU9lHpZ+0sFA3t7GllkFR/7UzuBpjSGXjVn7XldneV363GI7Aicx7
	 KYnA0y07CKZOfmh39uB0h9gg/n2o+mH6xCsscP8l19NQgAF9OzfsTLhStqRLUTgudCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546453;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FtF1qzhkZR5hpTOpYGB8l1iIB0n/EI5YvraCgeFtQtA=;
	b=pJDPivDRTflYiw/F+ww9BJkpGBA42p9C+pXx01vZv0iPnMbIhKPqJclBRKClIqfzn/j4
	 /1Z6RaTH1b+a0EgtRSQYvdzLGMW7LhYzp4UGabCDPXWOoXV23JEscE4nI8aYrD1IqMgJw
	 fAbrSeZBIjumWhKk5hTG/keDVOsl6nK/o0xqMEt8YYRtI4MSfpA2DF/CKrbxAkgB5RRaY
	 eeXOVOoEa1izpQ1r2T9G6cbFUZxfbXeTPETpVRHLb8YBASqnrIA3xHm42DbzW7PkefOfp
	 fGC3CzIdMoVgC2pG3MEiz82jlP2gJOfFMf0rMn8gcWtyMRmiB8NnTWxXcyuRJW92spQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+QxujzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE5A606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+QxujzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F23F1F000DA;
	Tue, 29 Dec 2026 12:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546453;
	bh=FtF1qzhkZR5hpTOpYGB8l1iIB0n/EI5YvraCgeFtQtA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A+QxujzZYGF87FgLfjwGobizzbSDlYu0sRQqToo8g6ggshMm89yT7++00XDKGfOh4
	 TCNZzE6w20xg3aIK3tlC9XjesRHtjKMNEIPrwB4pfBS1av9hm9LScyE3fy4F9UJ55I
	 yEHTN22Eqiz/fsvMztx+BftgMi8JdH//t8Sxsq8CXKUreqw2nEYsVzsruC3TRCXSb+
	 ADMbAtg8SaHddGJXRAyeRryPgt7ZXxU2UhN3Joy2IP3aHMoJgWvFn9GRRi84yHcqDV
	 vPPixFoYKhStaHBC5IGnoVULBoS/3PmdeZZ6a4hOUcDVhqgE82caQ+LYfE7JuDLW2R
	 vCKwNLIAZeBWw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:29 +0100
Subject: [PATCH mptcp-next v8 9/9] mptcp: pm: kernel: no cmd after a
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
Message-Id: <20261229-mptcp-reset-mpj-early-v8-9-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7254; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=N0R3aY3ak46TB6xJaDRUeNt+om/GhuPeOCb6AsQ2Pp0=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGszpAehuhhWRHCb6tBHFHpaqCF1ErXNWGFIeYgOiDf0a5Ncg
 Ih1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmszpAcACgkQfCLwwvNHCpf4NgEAoX0I
 3sinPtd7fZXz2Ih4QsQAhRo5T+KtMKXo8cMelwgA/0F1UyrZYLn2jPRF9HJbxF3iIggSi6q2BjF
 LKBQPDCwI
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When endpoints are modified, a connection can be disconnected by its
application while the in-kernel PM is waiting for its lock. If this
socket is then reused, the change was applied to the next connection,
even if it was not for this one:

- Endpoint removed: an RM_ADDR was sent with the next connection. When
  it is for the ID 0, the peer closes the initial subflow, and this
  connection cannot continue without other ones.

- Endpoints flushed, or 'fullmesh' flag changed: the initial subflow of
  the next connection could be closed, even while it was being
  established.

- Endpoint added: it could be linked to the initial subflow of the next
  connection, even if this one uses another address. This subflow was
  then closed when removing this endpoint.

- If the next connection uses another PM, its counters could be modified
  too, with a warning in __mark_subflow_endp_available().

Once the lock is held, check that the connection is still fully
established, and that it is the same one, thanks to its token. This is
done by a new helper, used by all the loops. The address of the initial
subflow can also change with the connection: it is now read after these
checks.

This race has been found by AI code review agents (Sashiko, Clashiko).
It has been reproduced for each case, by adding a delay before taking
the lock, with an application calling connect(AF_UNSPEC), then connect()
again with the same socket. For example, with Packetdrill, the RM_ADDR
was seen in the 3rd ACK of the next connection:

  script packet:  1.043428 . 1:1(0) ack 1 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4>
  actual packet:  1.043356 . 1:1(0) ack 1 win 1050 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4,remove_address address_id:[0]>

Note for the backports: without the previous commit ("mptcp: pm: kernel:
skip not fully established msk"), the checks done before lock_sock() are
different. The new helper has to replace them, and lock_sock(), in the
five loops using mptcp_token_iter_next(): the connections not fully
established are then also skipped, which is fine. This code is in
pm_netlink.c in v6.6 and older.

Fixes: b29fcfb54cd7 ("mptcp: full disconnect implementation")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
 net/mptcp/pm_kernel.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 2cb3eb16c622..54d05470e018 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1002,6 +1002,23 @@ static bool mptcp_pm_kernel_get_priority(struct mptcp_sock *msk,
 	return backup;
 }
 
+/* Only if not disconnected in the meantime: not for the next connection */
+static bool mptcp_pm_nl_lock_sock(struct mptcp_sock *msk)
+{
+	struct sock *sk = (struct sock *)msk;
+	u32 token = READ_ONCE(msk->token);
+
+	if (!READ_ONCE(msk->fully_established) || !mptcp_pm_is_kernel(msk))
+		return false;
+
+	lock_sock(sk);
+	if (token && token == msk->token && READ_ONCE(msk->fully_established))
+		return true;
+
+	release_sock(sk);
+	return false;
+}
+
 static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 					       struct mptcp_addr_info *addr)
 {
@@ -1012,15 +1029,13 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		struct mptcp_addr_info mpc_addr;
 
-		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		if (!mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
 		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
 		mpc_addr.port = 0; /* entries for ID0 don't have a port */
 
-		lock_sock(sk);
 		spin_lock_bh(&msk->pm.lock);
 		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
 			msk->mpc_endpoint_id = addr->id;
@@ -1139,11 +1154,9 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		bool remove_subflow;
 
-		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		if (!mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
-		lock_sock(sk);
 		remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
 		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
 					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));
@@ -1186,16 +1199,13 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		struct mptcp_addr_info anno_addr;
 		bool announced;
 
-		if (list_empty(&msk->conn_list) ||
-		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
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
@@ -1207,6 +1217,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		mptcp_pm_rm_subflow(msk, &list);
 		__mark_subflow_endp_available(msk, 0);
 		spin_unlock_bh(&msk->pm.lock);
+unlock:
 		release_sock(sk);
 
 next:
@@ -1336,9 +1347,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (READ_ONCE(msk->fully_established) &&
-		    !mptcp_pm_is_userspace(msk)) {
-			lock_sock(sk);
+		if (mptcp_pm_nl_lock_sock(msk)) {
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
 		}
@@ -1551,12 +1560,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (list_empty(&msk->conn_list) ||
-		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) || !mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
-		lock_sock(sk);
 		if (changed & MPTCP_PM_ADDR_FLAG_BACKUP)
 			mptcp_pm_mp_prio_send_ack(msk, &local->addr, NULL, bkup);
 		/* Subflows will only be recreated if the SUBFLOW flag is set */

-- 
2.55.0


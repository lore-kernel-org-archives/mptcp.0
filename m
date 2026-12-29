Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546452;
	b=BaaOSNtA94Eipdg4IQdPOWkf2I+YTE+znfkK506bVBHeUdF+n2GzOmf/hNMYdtQD8Ygf
	 EDg4YU94esO8zndr8ifltCu9UM8omPtzzcF9HXwr+9qa3dLtqZ1/EKiMRVkJ4x4M4C6fe
	 Q0FRURoIjzuuNMIaqaBzx9kXwxCuRSXwkOHmyDyBiI8ULUqf/3pBPoBt2Plu8txbzXdkZ
	 y1q/DFYkwgsg5agwqVjGcX+7n/spDkLDeLBzZIkJsytU+Kk22reW19qmRvj7Bsm3unCkh
	 aLo5Po93+YpwSMu79R2xIxHUQOpLwKWcYmV1pSmcgBjjAzKqZ/SfiVtAntyJ+oxJORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546452;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YSaIrNUZqAvJO4EvN9xiSOEF71waOtte0ZhhYS7eA1Q=;
	b=wO8/Y9n3T+mAPYqwwLEZm19BMke4mNIAOc51XznpwemsJAebqVfobrKeZgUjkxpFZsWM
	 tls/PPJfGkoe8R7QT55rORjvGqHQXGVUEaS5OcBGpvJGYSK5gE7duGmL/Lid2xWQwYjGg
	 NygbJ678gqEcFM+UULkw81YIB4byvoqT1+IfXU9bmJQhUWJ9YOyCSbT49bTY5QYexdk6o
	 IQlTh93g7oIwSPbG0CFg42tau2smfLt9PIhzprqKQVE0eAI8Qrf10JGk/49bL0IG5d8nF
	 +8m7rzferC5Tebc49mLc5+o/GZ/C3GZKjLp0eR8Sxy9qJOU9br1qe/K6VuorxpjtQYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IiD0b/nG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395AE606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IiD0b/nG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216121F000DC;
	Tue, 29 Dec 2026 12:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546451;
	bh=YSaIrNUZqAvJO4EvN9xiSOEF71waOtte0ZhhYS7eA1Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IiD0b/nGfb36HnYc3rO1TurqjG4KBrhQejmpk8TdXrHJl05jyMXNfsaDJsUDl1o2n
	 gfFHFU24On+8CvRQnRJhuvQyYX3P76akS2avEnKVO3J/n3y9QDlByZofP9BtsCxU9L
	 L6i5nMR0kPEdq20Ytuof0md994jJ5RvvKSMv2C/8CZvBQYkg9Xxherubbzrm4Imj+H
	 t547GD2A3cknM779iRulfW5oDgCOc2AWiLSwOT8As41f6rP0Roc47URzeAMiBUjFMk
	 dvhUkZTxSftPALQsT1QH7d81LvJdLAoDIeDEf57M1QgxBNQmRda6uXSnXIYKiYmx0E
	 VOaLF87kvOKKQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:28 +0100
Subject: [PATCH mptcp-next v8 8/9] mptcp: pm: kernel: skip not fully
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
Message-Id: <20261229-mptcp-reset-mpj-early-v8-8-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5384; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TKEOSALVnIE/6LKYnt1afWLAM25mqvuzED6tC2lkVpc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNl7Av3djPMW/iy42xi1z+Ony+nSgXJ/XeRdiqWU1da
 u7VT28vdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkXwYjw3St5uOPVUxvRE2T
 rZ+T7/1ZiVHc42r03lstz3nnuScJZzD8lc0U3h3daVjUOtnvgG3K+1cyfhN4C+Tnlzze8mLP+8y
 HLAA=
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
removing the ID 0 endpoint, or the one used by the initial subflow, or
when changing its fullmesh flag, as with plain TCP connections.

Note that the connection state is not checked: it might still be
interesting to do some signalling while the connection is half closed.

This check is lockless, without memory barrier, as when adding new
endpoints. That's OK in practice: a connection becoming fully
established at the same time only looks at the endpoints later on, from
the worker, so once they have been modified.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v8:
 - Commit message: also mention the fullmesh flag. (Clashiko)
 - Note (Clashiko, Sashiko): same as before for the lockless check, and
   the changes done just before being fully established.
 - Note (Clashiko): a stale mpc_endpoint_id after a disconnect is fixed
   by "mptcp: pm: reset MPC endpoint ID on disconnect", in another
   series.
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
index bdaf600d907f..2cb3eb16c622 100644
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


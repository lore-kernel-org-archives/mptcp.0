Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655771;
	b=e5VxPcAgrTCzZtcIzOyN2iwsTGgCzRGQZ/qhjmcXgPUzM+5stpQehpKVAeOGYui7QepG
	 fSRniRwEz7ETzRRqB3ek0LhtW7zQ5u71w6eXtGRdikZh64rsUTVR59FF8Hylv5Ut6/LTs
	 qiEypb1XBKKg+VP4blmjLADejrZVmPOKy8fpWx108bmQi/HLuieh20n0pnOlXlgZxaJpx
	 Foe/2ejrZqxzyBAUHb5Oiv2SjenJUG8farou62/D0Mvb3B7p+JbCj0no19B6B2FNsdJ9D
	 jPUn8pMgLC3jJZKGp4/c2sT95O6PvCL6R/6PFfnu/mpx9vmumC95STlWdksKCP8P8YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655771;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jg/l8gb4ZP0fcpdwdr7TO7wQeSY8FPgeg69PMxTmXhk=;
	b=r0xb55v2vKWCiT1eOE+GzeNVv8owsQoC+3CP6dNXnPgDxdKzeYfh9J0Ge/d7pdsbhU6I
	 lC0T+LeYDKzLGU0CJRvWXowiYQwZsqkHVBKij05o3PvALUPwjE88RAM0HZasyp60p1WhU
	 G2I9rgQzzYm8Q9OmROyCliORIKmrFfEGQKjkyXr3ir6lWOEUyHnCPRI9DACs/Eie45YaE
	 LiBqm79UOCiNGMCozvSmjSpK5sLvkoYsAQmiykZHq7dWslu6u2tMjmmrdyIzN7H8Yhp6s
	 dqjvsFjIkKJ95I/60BvBpsicd4AQgMtb2hJRwVmy07+DGLbb2AXXpkGI+nROU4+Wx5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T8/9rBmB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6089B606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8/9rBmB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822791F000C2;
	Wed, 30 Dec 2026 18:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655771;
	bh=Jg/l8gb4ZP0fcpdwdr7TO7wQeSY8FPgeg69PMxTmXhk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T8/9rBmBl6gsfy/mqCpXMuBK+uATcJr/gcV9YT8i+FZNvBTk18CyZZe9be0W1V7IO
	 QO0K1PIQpyMTlm1snJH5Sw7Xz3Xk0tW9dRmCrlnAHT2KUBw+bKlABLroL0EpvxDbU/
	 gw/t/Vp6kzKblo2KkYzcS0q9SywVkYrhaL+zeRDnzlpn+83H7Qzi9eIiXIY1YbQeCR
	 yk6MaHgAJ2dDHU4P0Ap0TCCTgFtq3gU1vL9ZwHBzgN5D2ejl62I5UysxigazbCyTg7
	 +dc2RI4fMy1yKIn/o1X898zdi28tGxRzMoxs3aWZrupaoqvG8CoDYPw6y5I6Bg7VKf
	 kfSZscop9Xpaw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:42 +0100
Subject: [PATCH mptcp-next v9 13/13] mptcp: pm: kernel: skip not fully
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-13-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6139; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=eBbXqrOOGiTvfXLkhy8Ipb4fSZ7f2cGBi/6gZrouYiU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/bnf+O4LmOR/IezkUZ7Tui2lHz3nTtnrsXLn9MzbK
 9oD1q//21HKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjARcy5Ghq4QnxufqvijbXt2
 BLoKt8zv/MgvtCpxaZSFnf/9DS7LuBj+JweEzIl8mrXviWiJdtNll88LomJ0dgRtMZ7rmvX1w9I
 IRgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When iterating over each MPTCP connection after having removed MPTCP
endpoints, or changed their flags, there is no need to operate on
connections that are not fully established: not ready yet, or after a
fallback to TCP.

We can then safely skip those, as it was already done when adding new
endpoints: no endpoints are marked as used before the connection is
fully established, and they are then all looked at, e.g. to send an
MP_PRIO if the one used by the initial subflow is now a backup one.

In this case, the lock is not needed, except if the PM was not going to
look at the endpoints, because there were none to use when the
connection was created: this has to be changed with the lock, not to
miss anything. The memory barrier is there for the same reason: a
connection becoming fully established at the same time has to look at
the modified endpoints.

After a fallback, a pending ADD_ADDR retransmission is no longer
cancelled when removing the endpoint, but it is now stopped by its timer
in this case.

When removing the ID 0 endpoint, the initial subflow of a connection not
fully established yet is then no longer closed, nor later. Such
connections are usually fully established once data have been exchanged.
After a fallback, the connection is no longer closed either when
removing the ID 0 endpoint, or the one used by the initial subflow, or
when changing its fullmesh flag, as with plain TCP connections.

Note that the connection state is not checked: it might still be
interesting to do some signalling while the connection is half closed.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9:
 - The endpoints are now looked at once fully established: the change of
   the backup flag could be lost before. (Clashiko, Sashiko)
 - The lockless check is now only used when this is already planned, and
   with a memory barrier. If not, this is done with the lock. (Clashiko,
   Sashiko)
 - Now the last patch, only modifying the helper added by the fix.
 - Note (Sashiko): the barrier in schedule_work() is also there if the
   work is already queued: test_and_set_bit() is always fully ordered.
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
 net/mptcp/pm_kernel.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index e6fbf1e0d93b..652e4cc00fb5 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1020,11 +1020,20 @@ static bool mptcp_pm_nl_lock_sock(struct mptcp_sock *msk)
 	struct sock *sk = (struct sock *)msk;
 	u32 token = READ_ONCE(msk->token);
 
-	if (!mptcp_pm_is_kernel(msk))
+	if (!mptcp_pm_is_kernel(msk) || __mptcp_check_fallback(msk))
+		return false;
+
+	/* The endpoints will already be looked at once fully established: the
+	 * barrier pairs with the implied one in schedule_work()
+	 */
+	smp_mb();
+	if (!READ_ONCE(msk->fully_established) &&
+	    READ_ONCE(msk->pm.work_pending))
 		return false;
 
 	lock_sock(sk);
-	if (token && token == msk->token && mptcp_pm_is_kernel(msk))
+	if (token && token == msk->token && mptcp_pm_is_kernel(msk) &&
+	    !mptcp_pm_nl_too_early(msk))
 		return true;
 
 	release_sock(sk);
@@ -1041,22 +1050,18 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		struct mptcp_addr_info mpc_addr;
 
-		if (__mptcp_check_fallback(msk) || !mptcp_pm_nl_lock_sock(msk))
+		if (!mptcp_pm_nl_lock_sock(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
 		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
 		mpc_addr.port = 0; /* entries for ID0 don't have a port */
 
-		if (mptcp_pm_nl_too_early(msk))
-			goto unlock;
-
 		spin_lock_bh(&msk->pm.lock);
 		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
 			msk->mpc_endpoint_id = addr->id;
 		mptcp_pm_create_subflow_or_signal_addr(msk);
 		spin_unlock_bh(&msk->pm.lock);
-unlock:
 		release_sock(sk);
 
 next:

-- 
2.55.0


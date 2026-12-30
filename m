Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655762;
	b=Lzkiv3dEsuJQtmajPZGTgMMUKOFOtJaXpjGQ+cl08R5c9286mLqzcFjPxyA+cjufLg20
	 Pi4SPZkeCjJVDztATZJYI3qVT5GrQdB+v1sAmn/88Xm+hgCsqtGFjXpXtPBtbVrUgHls5
	 mmi1gtHD5XDtfn0MUq8TQ5fk9z1dkxuCDEq9eXMTOQADkRbxw1B1cvc1VWuVOkDkAPAOm
	 9qMInI87c0CinmHEFmqlCltWjlCq4wENKQMk2bo0e6i5riCUA01bU2aZ9S+giDuSI3nsW
	 aaFzQiEhuJzb0L4o3bLqd7/L9lJg8J0rkoKYmvNzy3ln1V7J8E4LblN0XRXdLEH8iyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655762;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y9r5AMfNGRn8ydKEbT3PURJM1NbNPjUog9zEQ5hVCuE=;
	b=eDgzXzEgLVPEpL+/3EWPgaCrf7DSPj3XyUBuSwnUYpGMu4J9BdB9urFzeYtuFzKEq8Db
	 7oO/oUrT39c1Jig4DT1E52lSvC0NlLBBvj+r8MPZ5qBfIEw+dmkMhu4afztdtFj9nXqR7
	 a0uHB4rZYFQ6bZa4DO7RqakzuhdjvrAzfsM/iCd6GKNwU+/8EURL35q38cfFuGeIK66My
	 j5FTrkxVPd8N+sDQGaVkSgjeUuKOauVpQlGan8sbv9pu2PyGM6uK6LMNe5CuZc786gVnk
	 yXy+ezfywmtGCmLNXf+1+fUavKaNAqVX5/LDwqdn3IaXpMVgdGncpejs5rwcKhvtkMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJMyEkcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CE3606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJMyEkcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6521F00939;
	Wed, 30 Dec 2026 18:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655762;
	bh=Y9r5AMfNGRn8ydKEbT3PURJM1NbNPjUog9zEQ5hVCuE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cJMyEkcHsiPR8bxIXVfJjpoM6UYjCyFknc8giA+9uxZfhz6NVzzycP0DfKV4ADw+f
	 UlHQvIxVdIefbkTc+s4GbIDTYYUtP9a0J+WoX3O3NdbPS7SlI9giTEjgqp4Z7Hr1+b
	 XvkSP++xyzFHKnGF5vdnozbr8pf58dXgHESh9/UnhclmMbqPUG3FsVAoi7tRkNmicS
	 6pGPfJBj5+d5Jr+QYnSqiDDfnrm7k1OXK059EvgoSF/i0D+a6VdU5jktEKK6ooihjG
	 w5jS3dmnK1YmoIR69NqDBfyrXTSt7k1KcQ4Y+dM6pUmLAAL+11WqcE4EN6Z3TaSuRY
	 QYyKjCpx+Jjwg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:34 +0100
Subject: [PATCH mptcp-next v9 05/13] mptcp: pm: stop ADD_ADDR rtx after a
 fallback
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-5-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2591; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=dbVvcCY/8lm/W4o121dnY+AuGNzzl144Q8uJOwWnFds=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/VmtC59bST+8G3aBwb/0UuYL7ek1al/a/E1Zkhe1/
 L3bPOttRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQMVjP8s3nwjim85jNnmM/v
 vIX3OvyMgmfou/cveTD/p6W3cs6aYwz/sze/Fb84P2KN3+wHuee8DnUbRqy69ntFSKL8X1nWkK0
 yLAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After a fallback to TCP, a pending ADD_ADDR can no longer be sent, nor
echoed by the peer. Its retransmission timer was not stopped: an ACK
without the ADD_ADDR was sent the first time, then the timer was only
rearmed, at each RTO, until the end of the connection.

Stop the timer in this case, similar to what is done when the connection
is closed.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill, by sending
data without MPTCP options to a server waiting for the ADD_ADDR echo: a
kprobe showed that the timer was still firing after the fallback, and
the extra ACK was visible:

  add_addr_fallback.pkt:29: error handling packet: live packet field tcp_ack_seq: expected: 201 (0xc9) vs actual: 101 (0x65)
  script packet:  1.210507 . 1:1(0) ack 201
  actual packet:  0.377759 . 1:1(0) ack 101 win 1049

Note for the backports: this patch depends on "mptcp: pm: ADD_ADDR rtx:
always stop the timer before freeing". Without it, with the userspace
PM, the timer could still be armed when freeing its entry, if the same
address is announced again when this timer expires. Also, the function
has been renamed, and it is in pm_kernel.c in v6.12, and in pm_netlink.c
in v6.6 and older.

Fixes: ae66fb2ba6c3 ("mptcp: Do TCP fallback on early DSS checksum failure")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -next: the impact is limited to one extra ACK, and a useless timer.

v8: now on top of "mptcp: pm: ADD_ADDR rtx: always stop the timer before
    freeing", already in the tree, and mention this dependency.
    (Clashiko, Sashiko)
    Note (Clashiko): with the userspace PM, announcing an address after
    a fallback still returns a success, without sending it: harmless.
v7: new, for an issue spotted by Clashiko, while reviewing patch 7.
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 23c0adbf711b..a0226327f9c4 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -384,7 +384,9 @@ static void mptcp_pm_add_addr_timer(struct timer_list *timer)
 	pr_debug("msk=%p\n", msk);
 
 	bh_lock_sock(sk);
-	if (unlikely(inet_sk_state_load(sk) == TCP_CLOSE))
+	/* closed, or after a fallback: the ADD_ADDR can no longer be sent */
+	if (unlikely(inet_sk_state_load(sk) == TCP_CLOSE ||
+		     __mptcp_check_fallback(msk)))
 		goto out;
 
 	if (sock_owned_by_user(sk)) {

-- 
2.55.0


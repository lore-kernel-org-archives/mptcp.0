Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544192;
	b=atfDl+q5ZzYGSs7qIHq+6KofZGpOBp07CLvPwBH7QbU2hMJ6rtrO1zVmRZXwRAtqwxPE
	 6DOlwcCKC7OFTdi1g269iyGcE5oyIc6KqFRlVDGswflR/VgXmJGFuuowurPd2SOGFY+1q
	 /6LIZOX+2bDGFBRsl0ZAUDfGmBAGSJutQ/kyMXeJUEc+lKcdOdcB3TUwG35N30FdEdDDY
	 IOxlvZbwuUYw07x58rl28vsQiqSx0oENCROQa0G3sWSykwgy5NwLemI45UNggv0mP/j+X
	 ix6G//JlyBqFVsYvF0FmTltKGeoTu+6blamhE2AX+1mfjiMDdk3msPcqrSw7P8yUNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544192;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHmS7wERVx1hUA9wRD2/wD5y4lqMif5gMd3pK8Hzf+0=;
	b=MbPm4/tCEEGTh80tillwfmCELEM6EeLHGHYaPGZ4Rf7g6FNmNX1zEA27okK2kkyhsjWn
	 aKnSPRN6O3OfSXnbcs4tEo9xkCKUuz0AMgtFVdSkPtGThrPBhzcX5S2W7gV4BQgRXakPc
	 jBoA5iMMu/2a8plsnASEMYGq5ZJ+RVTa1K3UhFB5w09EUE/PYPOPrhfaa9yVjc5mjjRFW
	 Gfe9oWYby2oFMz2OFWz/etuXKcr91BHVJLqbWCdt8liTvilcMLbdw1LM16gZMrx6pvBk8
	 CNTta04xZZat7eP5jZlogn9C1aMxddcJUckjvJJaZ5vsUOzoMoxSIpwh1ZcUD4vh9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="cx/iJ6Mq";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=bSUhUMOI;
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E118606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 08:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E118606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=cx/iJ6Mq;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=bSUhUMOI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544184;
	bh=k5TKKpus8W9n93yr0IwkHMQElV74PS6EH5JVa+K2e5I=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cx/iJ6Mq7LVZ6SpvX/rqBtlwYKvdEq7+8OejwAeIpwMudGigs2KDl45qIZeKh+pf8
	 Q4xtLOZoDKn9VbKVYwmPGej0QjfULxFTekgZPPIHalrV20nyDzGd12Dc/HVRUd7ocg
	 rZm98FIuhtgAygGzzPmoHCea4KJvThrSU1GpGLMfK7iO758bCY9s6VeDYLqJLW+Mh3
	 +BDiQHOrDEunqeD5lHrwxt/nMfxTYHlh0/mkPDiu0DtCGClBMm/M4sYBWeljYH9NpP
	 lrSBG6fSQ9w1CCSPd88dEHhDtp3F8gZ34pvFKuI/lRMxiWaBV5wvua0o0EdkLBNaAg
	 +l5lsyA/8sVoQ==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id 32oLXOwRT2moDC1z9BeNLA
  for <mptcp@lists.linux.dev>;
  Sun, 06 Dec 2026 08:03:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544184; bh=k5TKKpus8W9n93yr0IwkHMQElV74PS6EH5JVa+K2e5I=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=bSUhUMOIo0aVaj36CzDEIvkoM9GbCdhA8tCopDcOJ8Y+4jVp/7M3lx0bHlFWxiSQE
	 9cFpgml0x5Cy2yeOfLHG0HHOpsQ66cyTm7c6opbpp8iFb9WtH46y8hO93UT4hrIjfz
	 onTw6sBKpgsWtwB6i+acUwON0lKcjlrzPcYI3mFEhD5lpDAbDkfDIChR/D4HRIBlON
	 6VC1VqS661NNMIgHvh2e00SgryT4NVRs+eby4nAO3nDXsKtCUvTC8PBWZs5GU/K0DH
	 BSijasBKz0LJAyxU0ekSfhTW4zCfP9brjId2w2JDPoMPzJU/3MpX6XXk1mcJGcrjzb
	 xdu/3dcoqixQw==
X-Session-ID: GU1qSQ+ER1O5wOEfQJ694w
X-Works-Send-Opt: wdYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAu9jAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: eqYwFxMlFqJZ+HmqaAbw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id GU1qSQ+ER1O5wOEfQJ694w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:03:03 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
	MPTCP CI <wpasupplicant.patchew@gmail.com>,
	sashiko-bot@kernel.org,
	netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH net v2] mptcp: pm: keep port-specific endpoints from becoming ID 0
Date: Sun,  6 Dec 2026 17:03:02 +0900
Message-ID: <179654229702.483753.14916978481562491065@skku.edu>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The in-kernel path manager can classify the endpoint linked to the initial
subflow as ID 0 even when that endpoint has a nonzero port. The resulting
port-bearing ID 0 ADD_ADDR is stored with that port, but ID 0 removal looks
for the required portless form. The stale announcement then makes a later
announcement hit the warning in mptcp_pm_announced_alloc().

Normalize MPC endpoint lookups to port zero, and only rewrite an endpoint's
ID to 0 when its port is zero. This prevents the invalid port-bearing ID 0
entry instead of making removal accept it.

Fixes: 2ac7d6e62076 ("mptcp: pm: kernel: drop pending ADD_ADDR when removing ID0")
Suggested-by: Matthieu Baerts <matttbe@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Redesign the fix as suggested by Matthieu Baerts: a port-bearing endpoint
  cannot become ID 0, and MPC endpoint lookups use the portless form.
- This also avoids accepting a port-specific ID 0 removal and leaves ID
  allocation to existing endpoint registration, covering both Sashiko v1
  findings.
- Rebase onto the current net tip.

v1: https://lore.kernel.org/all/179633974213.577499.3953204420789445318@skku.edu/
review reply: https://lore.kernel.org/all/179643157808.1720724.7878838225779958071@skku.edu/

This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 net/mptcp/pm_kernel.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index f7396628490e..0c16812c4d36 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -314,6 +314,7 @@ static void mptcp_mpc_endpoint_setup(struct mptcp_sock *msk)
 	pernet = pm_nl_get_pernet_from_msk(msk);
 
 	mptcp_local_address((struct sock_common *)msk->first, &mpc_addr);
+	mpc_addr.port = 0; /* entries for ID0 don't have a specific port */
 	rcu_read_lock();
 	entry = __lookup_addr(pernet, &mpc_addr);
 	if (entry) {
@@ -368,7 +369,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 
 		/* Special case for ID0: set the correct ID */
 		endp_id = local.addr.id;
-		if (endp_id == msk->mpc_endpoint_id)
+		if (endp_id == msk->mpc_endpoint_id && local.addr.port == 0)
 			local.addr.id = 0;
 
 		/* If the alloc fails, we are on memory pressure, not worth
@@ -409,7 +410,7 @@ subflow:
 		__clear_bit(local.addr.id, msk->pm.id_avail_bitmap);
 
 		/* Special case for ID0: set the correct ID */
-		if (local.addr.id == msk->mpc_endpoint_id)
+		if (local.addr.id == msk->mpc_endpoint_id && !local.addr.port)
 			local.addr.id = 0;
 		else /* local_addr_used is not decr for ID 0 */
 			msk->pm.local_addr_used++;
@@ -975,6 +976,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 
 		/* if the endp linked to the init sf is re-added with a != ID */
 		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
+		mpc_addr.port = 0; /* entries for ID0 don't have a port */
 
 		lock_sock(sk);
 		spin_lock_bh(&msk->pm.lock);
-- 
2.43.0


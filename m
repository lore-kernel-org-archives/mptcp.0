Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486001;
	b=QUTLvgFCXf4XhSrHpAZlfhLKbyoH7ei/5ApXkfz1+v7DAiQdkkbGEsz6Qk3Vs8mJLkpI
	 i07DdSyBnk5wf4K7b/DcAHu1n/u7LU4nleJ6jDh/rsUzYwmcBFQNK4NE9QM2GAoYWBS2w
	 ZkkrOWTtJhdbzdUmhmKbld3AJBo1IO0CUEu8bqLltuF2+4XiKndxzvoyOXCWSHgetmv+V
	 1+xf1lv4n+5MIcFrtFWR0SOUvjfMCGlYHqiBjWh6fQIPnAyaBaTmzzOmEfSJ9H5apk+Mo
	 5t4Q9j+qeT6oSTuO68AE2uC6SWsqC/K1SFdter4Enb8k9TQRV34gwUdlS4yZrHBNkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486001;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QiDWnbRgzxJ7VU7aGnoKXRFacn77VroAG2h4ePLinLg=;
	b=OmdW3duV7CFCHdhQmqPaKHH4xFaWIqU2193MRdkPm1KNrPSrbC+vf5U46IB3G4aBSzjp
	 CHWqx5kPiIupP+WYtZclBDRnwUMHEBKpIKiicd4H8Y7DHPJVMMJKoZLeFNp2QoJ8nIixq
	 7YoQ6CWIuT1pSh2fWZ7zUk3/gKwd85tyRzP/VcZv4uUldfoVTEQzLvKAm9bcmhuBqFre7
	 taOI5OrwB0XANCKovdvKY57X6NA+511uAmNlq4KpKNNdN7OB1edwhzfIB3L2Bez2oNRE4
	 0HWIdrPnCWLMRjVd2dVw/j6rqO3XYRE3N3yoU88Dk2BxLmX58TGp4PiA46jGldGQKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0H32pwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683A3606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0H32pwR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C4F1F000DC;
	Mon, 28 Dec 2026 19:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486001;
	bh=QiDWnbRgzxJ7VU7aGnoKXRFacn77VroAG2h4ePLinLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=I0H32pwRBT84RESCG2kFCZOxN0oVNgBmIKoURVRRTQzPl2Blj67piM0CIbb6cDL0C
	 G1rGi90fpEvwg3FpyhZGOAUO+jUHzNHP6b7BXweJJQ+Rbkw1LpTMeb7IHhJD81H6Z6
	 0zrns890vLIiIW2dirirS8n/xW6fjUiVLH5MayJxdySJsdh/3DhBy8IoyFoWl4LECi
	 jyWnJFa7b6fp3Sl6hF0WLcPkcQxe2qWUehovA0sSqQUOPCq3agsNrO9kqCOhw8tDn+
	 phnO7MQRa0yZdh4O2Ityh0ITENRDJyr+zP45dBtQcBy8zaKIPnEzPyq+MqmsVByxtk
	 GlThY7ZK3B5WQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:26:00 +0100
Subject: [PATCH mptcp-net v4 18/19] mptcp: pm: kernel: laminar: count used
 endp once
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-18-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3225; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=YYKkcAKiS9f/tF8+NQMLdsDjG7Hpj0lJN2zWKc8tZQk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt8L4JzKdNrW6qLItCMPt0a/P18kdHmt0oOZDseU/
 hxWVN81paOUhUGMi0FWTJFFui0yf+bzKt4SLz8LmDmsTCBDGLg4BWAi/SIMfyXdw6qb3W51nXkR
 91/c6smPR3bdD1+cOpS9zPHyLtuTGj6MDA2R0yac/n8mS+TO9mMTS+XPfCxwnTLVJuvCw/vyAv7
 harwA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A 'laminar' endpoint can be used again when its previous subflow has
been closed. If it also has the 'subflow' flag, local_addr_used was
incremented each time, while it is only decremented once: when the
endpoint is removed.

Once this counter reaches the number of 'subflow' endpoints, the other
ones are no longer used. The other peer can also increment it by sending
ADD_ADDR and RM_ADDR in a loop, until it wraps to 0. Removing the
endpoint then causes this warning:

  msk->pm.local_addr_used == 0
  WARNING: net/mptcp/pm_kernel.c:1113 at __mark_subflow_endp_available+0x46/0x50, CPU#2: pm_nl_ctl/3519
  RIP: 0010:__mark_subflow_endp_available (net/mptcp/pm_kernel.c:1113 (discriminator 2) net/mptcp/pm_kernel.c:1109 (discriminator 2))
  Call Trace:
   <TASK>
   mptcp_pm_nl_del_addr_doit (net/mptcp/pm_kernel.c:1145 net/mptcp/pm_kernel.c:1260)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1116)
   genl_rcv_msg (net/netlink/genetlink.c:1196 net/netlink/genetlink.c:1211)
   netlink_rcv_skb (net/netlink/af_netlink.c:2591)
   genl_rcv (net/netlink/genetlink.c:1220)
   netlink_unicast (net/netlink/af_netlink.c:1342 net/netlink/af_netlink.c:1368)
   netlink_sendmsg (net/netlink/af_netlink.c:1927)
   __sys_sendto (net/socket.c:798 (discriminator 16) net/socket.c:816 (discriminator 16) net/socket.c:2281 (discriminator 16))
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Only increment the counter when the endpoint is marked as used, like
elsewhere.

This issue was found by an AI code review agent (Sashiko), and can be
reproduced: with one endpoint, and an address announced and removed 5
times by the other peer, mptcpi_local_addr_used is set to 6, then to 5
once the endpoint has been removed.

Fixes: 539f6b9de39e ("mptcp: pm: in-kernel: add laminar endpoints")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note (Clashiko): a peer can also trigger a warning in
mptcp_pm_nl_rm_addr(). This is not new, and fixed by "mptcp: pm: kernel:
no warn on unexpected RM_ADDR", to be sent later.

Note (Clashiko): no selftest for that, but a new Packetdrill test.
---
 net/mptcp/pm_kernel.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 5aa085009ecd..4b450f543bde 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -569,12 +569,11 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 		local->flags = entry->flags;
 		local->ifindex = entry->ifindex;
 
-		if (entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW) {
-			__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
-
-			if (local->addr.id != msk->mpc_endpoint_id)
-				msk->pm.local_addr_used++;
-		}
+		if ((entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW) &&
+		    __test_and_clear_bit(local->addr.id,
+					 msk->pm.id_avail_bitmap) &&
+		    local->addr.id != msk->mpc_endpoint_id)
+			msk->pm.local_addr_used++;
 
 		msk->pm.extra_subflows++;
 		found = 1;

-- 
2.55.0


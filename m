Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546446;
	b=wdzC+bSdZKTRTWm5oRpMEvlBaqgL4EV4vu/RQcbxBSCaZs7XrmT2+GZGgjjrceQVzgpP
	 hSPVgv720KZwdKc14c5HHu63MvVEPijQIjqgPJNMs/i3y+PSE7aN/x2o63kIYot0gPYD1
	 dXFo4mFjWZyXB/dk7u+iJLvipAjlrYt+YlP4sdwkPPA+Jg6tqnBJabwpV1FG8NWcxFo04
	 JgsW1HObX7jJjsThKpjwJnoXMXwd1/hpzDIPqaf+miRRWxkGyiB8NYfD/asGi5H5ZEiaU
	 HHbfgLkO/NvJY+e4qM0c3deDccbQEkKwyeD3BN7AjO8735d31CtsFklv/bQoafJERxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546446;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F8NZ4Fl5S062vIxcVjpMmXBFjniIZEFT7EM3ybwrd74=;
	b=g9yNvC+0DsKbx5vb/O43M/X6atV/yN6yN6KNzIhNIVfZtejRKF4zRX6uaG8WufyHGx5I
	 1RLBHYWIIYHQOS6Aw76Y8wAHTZ37/wpJJ5539OqL6rS0kTmTRD8aqSbOtEgcZbn+ZvrpS
	 X9Q5XuF/agdvNdpozo1NP6Daj625nmZWL29HoYJyEhRdbmLTgXQgIWbmNUq5DwdCBQ2oW
	 FeHYvt30LcWgE0v5QFJH9ANoHPjknUP2Ugwf22ony5PfXnaGt79yOVLOp2L4ZngSJkVsk
	 Dzj+Ga/HPFMjSWI17cVhgYPPj3i75KIYtBLbauC1jsn2wTrUqCqlHwbO4XcMOqE6new==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yt1Z6HzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C53C606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yt1Z6HzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5081F000D9;
	Tue, 29 Dec 2026 12:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546446;
	bh=F8NZ4Fl5S062vIxcVjpMmXBFjniIZEFT7EM3ybwrd74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Yt1Z6HzJZfw2eqYTY/VfqMVTaFprWUsb9S0AvWZGjpib3pdRVo0FFG2CxpnHpJa2z
	 XIgJdjsJb2ZwxdJIXUQo7KccA9Epbyv83VsF6svFT+M5qkGV1xf40GB7KSNc5j6M2G
	 KyFLEpEL3IN7inN/2SDlC6iOiJaPqdzLgk5F39t/cCYSgpuWdugLIg/hu9lwe2pw9D
	 wbSTqfLopi17fUdCy0Y83IzELI4idgkra0wqiP/h8AdI7lJdRhph6zlmH37RdGltJw
	 o8bakgFaJgLsFJWjDwVR9tHX2w3VT+YQHI+bVHGJ3UTBYK4RFU+thfuO+0VKybRzCg
	 l8FOTrRgLHR2A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:23 +0100
Subject: [PATCH mptcp-next v8 3/9] mptcp: pm: stop ADD_ADDR rtx after a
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
Message-Id: <20261229-mptcp-reset-mpj-early-v8-3-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2447; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=SOiZTFwfX+PXji2BqXFnfdMGZHSsMP7EkKZTs4kdov4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNlzCv+CLz+Dfnot7PnvlbTgVuYVxiumxbfMLduOIgT
 flH6xe0dZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzk3mWG/1H5PQ3rJ+a3S01X
 SA1o2rtheZvy+Q5PqXs7HLmf3f+d85KR4c72Gveobwq78i2DvHx2sqlrlmWHcAsdEY9KVjtwfQ8
 fAwA=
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
v7: new, for an issue spotted by Clashiko, while reviewing patch 7.
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index d23589ba4f94..577fc9ae3a7d 100644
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


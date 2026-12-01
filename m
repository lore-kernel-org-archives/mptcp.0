Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102463;
	b=I0+f0+oqCvYDrsyJcUuNmpXTk54d75ZGxG2R4Jkdhe9nL1Yql4ujUJYDLEHb2CijYS5l
	 90fGB/HD3h/LgIZpS6Tw992WfGBDhrOG4piLfXhTY7zTARFtrCh8jGtoWH54OSDDuFNus
	 Neuc8nOWtZNZud91zowgKku8egaLnAjbP/EOG/E0jiwI5hnZacz0DL72cZ06Af4ygefcx
	 xI+PZaBmKG1GwDzwZsattRPV/JRGp8/pH3q+OgvlrFbeB2K8kuBDUXFYyC86wAwGneUjq
	 LHIH9nwd3iKgpTYj9NKG6q43eh2B8zFUDH+gbR1fFQuukLWaK8fUUPwkr6mLvyFjtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102463;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+T3faqw91PWpxSxGqNtaQKE5RtcXhckNwgaNIHAUpMo=;
	b=2RtQ0kkBDs5rFCEtqLHE5S9T7QFtp9J6X+CmmBz7NK5DTpa8jlKTmUnEgWcZ1R+FU1GE
	 os3NtO8thQ1Fy2zdwyOpRSw4ni5q0nCGj6NP5LHbRsML+dpu5cZ3v/8/Xsfz9b8frd6tN
	 kUSjfMxB4OAKhlKcbSNJ8ha3wohil0yJ/qkC18pDquHE/OIXZlVPIUuiwn53At5Mp93Sh
	 Y3ws6KUeGyl3UeWqNwdrq+tRYkeauUT7ueXimC+1BN23T5BivptaCgu/Ds48HXSXLgH/f
	 +dT7cEFN4hV+wxMwMdgp9Uv1uHePjJDqn6Uep/PVCC7RqKs2YRYZi0sqk3OxdlzudBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKutQZcj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F16E606A31A
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKutQZcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D43E1F00898
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102462;
	bh=+T3faqw91PWpxSxGqNtaQKE5RtcXhckNwgaNIHAUpMo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=SKutQZcjBPjZ0KXOJHLiJ8/ChLh6OEzGzhmv7G+rVPfn4U1x3dw5kx0V25pg81Jj/
	 O1g+fwepc0dAStC5pRqJxjOZGtlfzRA4nDTslZbSr7c9c5HD76kKJSos7s5ACErclA
	 iaVJoI2abmSszoXWY6jxF234dQy2LzqCGKl47AwVdZ1NgAdAPM1dlaVl0hjLdeglce
	 v82lxjCgkBRRaw77z7uFaBG7I72BAGepi/eL9fo9Fc6O1UP85dY2a9bp6EKAUKjU6w
	 UuBiwaX9t1dsKGh8OnbNIkEcGXFqOmAmNEV0u3snRI8EOEz0udo8tXb2iUAGQyLLI8
	 Rsh9lMtZahAQQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v6 5/5] mptcp: add mptcp_inq() for SIOCINQ
Date: Tue,  1 Dec 2026 13:20:49 +0800
Message-ID: <7ed18ec43a0ce3dee49a39385df6624acfad1ae9.1796101973.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796101973.git.tanggeliang@kylinos.cn>
References: <cover.1796101973.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

Add mptcp_inq() to compute readable bytes at the MPTCP level using
mptcp_data_avail() (bytes_received - bytes_consumed). It returns 0 during
handshake (TCPF_SYN_SENT/TCPF_SYN_RECV), INT_MAX when avail >= INT_MAX,
otherwise the actual byte count.

Unlike mptcp_inq_hint(), mptcp_inq() does not include the FIN byte. Switch
SIOCINQ from mptcp_inq_hint() to mptcp_inq() so that FIONREAD reports N
(not N+1) when N bytes are unread with DATA_FIN pending, matching TCP's
tcp_ioctl() which subtracts the FIN byte.

Fixes: 644807e3e462 ("mptcp: add SIOCINQ, OUTQ and OUTQNSD ioctls")
Co-developed-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c400c6edd034..840dd6cc3d5b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4419,6 +4419,21 @@ static int mptcp_ioctl_outq(const struct mptcp_sock *msk, u64 v)
 	return (int)delta;
 }
 
+static int mptcp_inq(struct sock *sk)
+{
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+	u64 avail;
+
+	if ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV))
+		return 0;
+
+	avail = mptcp_data_avail(msk);
+	if (avail >= INT_MAX)
+		return INT_MAX;
+
+	return (unsigned int)avail;
+}
+
 static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
@@ -4432,7 +4447,7 @@ static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
 		lock_sock(sk);
 		if (mptcp_move_skbs(sk))
 			mptcp_cleanup_rbuf(msk, 0);
-		*karg = mptcp_inq_hint(sk);
+		*karg = mptcp_inq(sk);
 		release_sock(sk);
 		break;
 	case SIOCOUTQ:
-- 
2.55.0


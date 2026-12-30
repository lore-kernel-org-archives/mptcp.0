Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655758;
	b=toGewC54mx8GuOjbdLJQBSLe+dkHdl+57F3nrL1x0kQj5owrz/CfPmQIRfCGVrGvKpmF
	 OVxKNehdVqjb2l54dQl9UmF5Z3/JF0jzQ4zBKuljTOt2Eeq2Vvvys4pmwpwA0HeyplQ2N
	 Yo04+6ZsC0n0Mae8EiDAU3K8mP0ARWUhznSS/bjFMzqEoEpZitOF8akyJZWPXFS9Rr5GW
	 C/Z3DRTaP68HPpeIpVhtfmHs5oTtOUAvmkh8YRPV6MqTC0Ilio4lYDQtzqqhY6Rin1hRT
	 pTQllxsJLS6/Q2U441/dSBMuTr+hHwDA7ZE+6LEiUluv86czsqSkNVw+0wjVXVRB9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655758;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dLIYvo7tdt9Q2JMwLpPljL8/zxQNBxzlKcD0I2fsNXQ=;
	b=NEPd2vilgt8wFGC1X+lbs3BrrfTezSOTXBNWcZH//6pFSaKFxaJu5BQZ1tgRNb+++4eG
	 CTXGsAJVwX/43ON/TfiNGK8Y+cH8UusfeYuDhvK0I5ihAoXixBYi4LEc2s5e6cHv+26EE
	 N88nmElTI7ezL/YuhTJpORy4XzgwtslRM5Mz/JKaHwDP68aJw03bZu7BymdIfc/xgG7Gc
	 KaRotlONtz40g+NygPiroe0B45Cpc39VIBMG1VYz+2Av8OZSkvpqzqDfXo1+3a7ChCGKm
	 HlT9ROdG4RpLjhGmDa1cupJk0AuCxcohLGzjybumgyLuTaeezaTKY4C3aavjrfoEVcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/XciZlo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430A1606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/XciZlo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D1671F000CE;
	Wed, 30 Dec 2026 18:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655757;
	bh=dLIYvo7tdt9Q2JMwLpPljL8/zxQNBxzlKcD0I2fsNXQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k/XciZlo9pWiEri76NjqzjhalnELQ2yTlEoDNar9hXdOF7JFqpr4eXmIBlrfnpbfp
	 AoU4itnqcHxmBx/USlcPB1lmZZhLnM3wteLnRyIZniSEME2Qa55DVapksEJuLFCwYl
	 7bmg9RfMERH+L+2TRpMahY77KNq+d3PdKYyjlPXBNuRJOtjwMetJiZyS7i3Q+r/N/6
	 JOs/EeOcxQFMVhxTMeHvLQhnocbXvl18q3BEfE6M+60DYMr/f2Os4l96RT8mEXpac4
	 3pkE4tmrROKo1KV8+ppQjHUkyS1XrE5YrlGZhno9ZluAIeKzxSu4nODeDrhgjTBIJD
	 YEg2djkCRcQ1w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:30 +0100
Subject: [PATCH mptcp-net mptcp-next v9 01/13] mptcp: pm: kernel: fix
 ADD_ADDR before fully estab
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-1-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3973; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=WPvUo3uvl043q2R4rZ8NXAjeClCibrzUNLETPMJ1U28=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/Znmv92iWtTUbrZU4PDh5x807/xRF3zJar1dfunHI
 7vkk1MLO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACYSepaRYbZfz5SQdCP7gh/v
 Lgp/F0g6e6Ynnq9Y1+YfV79TvbjEO4b/zkzyP/znvgtY5cmy1kP98tRZ+Ryzw+e9V59zYIlS+jl
 WLgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

An ADD_ADDR can be received out of order before the connection is fully
established, e.g. when the previous data packet from the peer has been
lost. The in-kernel PM cannot create new subflows at this point, but it
was still sending the echo: the peer doesn't send this ADD_ADDR again,
and no subflows were created to this address, even later on. Also, some
endpoints were marked as used before trying: the 'subflow' ones in the
C-flag case, or when they are also 'laminar'. They were then not used
for the next ADD_ADDR either.

Handle this ADD_ADDR, and send the echo, only once the connection is
fully established.

An ADD_ADDR received by a half-closed connection is still echoed, and
the endpoint linked to the initial subflow is still looked at: an
MP_PRIO might have to be sent. But no other endpoints are then marked as
used: no subflows can be created either.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill: no MP_JOIN
was sent once the connection was fully established, nor after receiving
another ADD_ADDR in the C-flag case, and 'local_addr_used:1' was
reported by ss on a half-closed connection.

Note for the backports: the ADD_ADDR status is handled in
mptcp_pm_nl_work() in v6.12 and older -- in pm_netlink.c in v6.6 and
older -- and in pm_work(), in protocol.c, in v5.10. There,
mptcp_mpc_endpoint_setup() is not called when receiving an ADD_ADDR: the
second check can be added after having sent the echo. It is not needed
in v5.10, without the C-flag case.

Fixes: b93df08ccda3 ("mptcp: explicitly track the fully established status")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -net.

v9:
 - The ADD_ADDR is now kept until the connection is fully established,
   then echoed and used. In v8, it was only echoed, and never used. New
   title, message, and Fixes tag. (Clashiko)
 - Note (Sashiko): another ADD_ADDR received while this one is pending is
   dropped, and an RM_ADDR is handled first. Not new, it was already the
   case when waiting for the worker, but it can now last a bit longer:
   the peer sends the ADD_ADDR again, and an address removed that early
   is rare, and only causes a useless MP_JOIN.
v8: more accurate comment, and commit message for the C-flag case.
    (Clashiko)
v7:
 - Still look at the endpoint linked to the initial subflow, e.g. to
   send an MP_PRIO: later if not fully established yet, or directly if
   half-closed. (Clashiko)
v6:
 - Also skip half-closed connections. (Clashiko)
 - Comment: drop "yet": now also used after a fallback. (Clashiko)
---
 net/mptcp/pm_kernel.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 15c15718e982..8cb5c7771ece 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -699,6 +699,10 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
 	mptcp_pm_addr_send_ack(msk);
 	mptcp_mpc_endpoint_setup(msk);
 
+	/* No subflows can be created: don't mark endpoints as used */
+	if (!mptcp_is_fully_established(sk))
+		return;
+
 	if (has_subflow_daddr(msk, &remote))
 		return;
 
@@ -1633,8 +1637,13 @@ void __mptcp_pm_kernel_worker(struct mptcp_sock *msk)
 	struct mptcp_pm_data *pm = &msk->pm;
 
 	if (pm->status & BIT(MPTCP_PM_ADD_ADDR_RECEIVED)) {
-		pm->status &= ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
-		mptcp_pm_nl_add_addr_received(msk);
+		if (READ_ONCE(msk->fully_established)) {
+			pm->status &= ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
+			mptcp_pm_nl_add_addr_received(msk);
+		} else {
+			/* No subflows possible yet: once fully established */
+			WRITE_ONCE(pm->work_pending, true);
+		}
 	}
 	if (pm->status & BIT(MPTCP_PM_ESTABLISHED)) {
 		pm->status &= ~BIT(MPTCP_PM_ESTABLISHED);

-- 
2.55.0


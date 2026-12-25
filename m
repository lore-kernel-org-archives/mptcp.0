Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201500;
	b=rjXVET49Yu5vgYPBxJcn6+Kws7G6Bdotn9UvqA+aU08QUk3EOjxEpiziYPApLzE3YJFZ
	 AcWIyHwgg7gyyzeYz5A1DVppAsN65OG/xD5cUFsIYgHvnYZuzSClq/3YoGXw3Odlyr4td
	 8P0DwZK//kuOcIBbQukdQ+mG8gNw5cm76DWSDrLbVbAzjPlbQq5IegzXAOyhykfH8WZ0q
	 OxadWyVDuKp0PklB78ycb9aBoN0+jA2e/yFEqEPJE1PjKmRMN56n4+mOfm2dzPnvudXDU
	 MyK7Sv302nQYhssXuiiX94Lt0d/Gp6aRMMySMCDqnLYNp0j3W8ak84efChkkRABSb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201500;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Xx4FX82oqni+FznZUudCvdrKPMP8X7se1hDyrga5AM8=;
	b=M/exG6+CBKKK/E9Qq15Vc+ABzsBqiMWqW8jHiVIEFTaajCOgdo9qh+sVMUxzG6LHa+vC
	 J1Y/WjHzKT4p/ilJCH/lIrk7iVbpd7902C1YlRuZinSoaeAsBu+ND3aUKdqStO926/pfT
	 2QV+pEvTY+o2ojjbit7zaHVGVxY7bVmnE8qwyJKPgKZ05doLevvsjGQt/p9PppeaJgjxB
	 /zGA5Ljp7uR4XXZw4/tK/Kwg1arRDRUM2j3jPPxdKPND7uWxzN1fuSvSX29trIYbHNkZ6
	 1yR5ipw8fhlF6g/+ZVRZ3BYuV8NInF8KmLZ4ejLqTpci5zGQap5FNm2jSZcfTueL+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpvd5RNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABD0606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpvd5RNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98501F000DB;
	Fri, 25 Dec 2026 12:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201500;
	bh=Xx4FX82oqni+FznZUudCvdrKPMP8X7se1hDyrga5AM8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lpvd5RNUslyYXBx1D46Z6RXXLiDVa9aH3QFUSKqYymEHVIHrQoV61gCSHJbJH46NY
	 opd+b7adCyj8xvLLXIsjwOFAT5g5Zr1atPosyQtvat5BSgvuDOBdamTd/rlY7X3zmz
	 olvBDchf9wTr+piZqBgBECpxV//88rI4nRU0UVLGp0Oe9/kEih81ZFFOYBZ3B1PdLC
	 7g60pqDkvN5jTV0L1lV4BzpxkmDCFHJEiie9grBHq8vpCcRW9BDVswlVfn66jQBrzj
	 cbh0LPoaXrDbp7yUhAav+i0EWwy7HyGUD+JPjiHRNxW/yzn5CvvfSCeojpzHVmWZbf
	 P5XQiTwrqfGxw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:21 +0100
Subject: [PATCH mptcp-net v3 17/19] mptcp: pm: reset MPC endpoint ID on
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-17-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2076; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=r1uuIcZ1NzPrIs0D5iTJu8y8tlaFU9hGxtewtZdNV3o=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EjpKH61IqFzAd3DzgVN6nu3FInaGFXszA58Lr/rVs
 9JXPau+o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIsngz//f6JnF/xWWfC6smf
 vYo/vTlw2F24K6vHh8dnOZdEY5FXKiPDTtMbm856/V9558y62oKAptVJ2mfWmk6zXBLrdmHmxVv
 XGAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The in-kernel PM saves the ID of the endpoint linked to the initial
subflow, to use the ID 0 instead for this endpoint. This saved ID was
not reset on disconnect.

If the socket is then reused to connect from an address not linked to an
endpoint, the endpoint with the saved ID is still seen as the one of the
initial subflow: its subflow is announced with the ID 0, and when this
endpoint is removed, an RM_ADDR with the ID 0 is sent, and the initial
subflow is closed as well. If no other subflows are left, the connection
stalls.

This issue, similar to the one fixed by commit b70a1c40bd71 ("mptcp: pm:
reset MPC endpoint ID after flush"), has been found by an AI code review
agent (Clashiko), and confirmed with a small program, and a new
Packetdrill test, where the subflow from the endpoint with the ID 1 used
the ID 0:

  kernel_id0_disconnect.pkt:38: error handling packet: MPTCP option mismatch: 30
  script packet:  0.512753 S 0:0(0) <mss 1460,nop,nop,sackOK,nop,wscale 8,mp_join_syn flags: | | address_id: 1 receiver_token: 4037027726 sender_random_number: 434288182>
  actual packet:  0.512808 S 0:0(0) win 65535 <mss 1460,nop,nop,sackOK,nop,wscale 8,mp_join_syn flags: | | address_id: 0 receiver_token: 4037027726 sender_random_number: 434288182>

Fixes: 3ad14f54bd74 ("mptcp: more accurate MPC endpoint tracking")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3: new, for an issue spotted by Clashiko in the last patch of this
    series, and before in the review of another one:
    https://lore.kernel.org/179221642289.3135.11740381750915982127@kernel.org
---
 net/mptcp/pm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 96cc74bda8c8..bf1d8f7ec14c 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1231,6 +1231,7 @@ void mptcp_pm_data_reset(struct mptcp_sock *msk)
 	pm->rm_list_tx.nr = 0;
 	pm->rm_list_rx.nr = 0;
 	WRITE_ONCE(pm->pm_type, pm_type);
+	msk->mpc_endpoint_id = 0;
 
 	rcu_read_lock();
 	mptcp_pm_ops_init(msk, pm_name);

-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486000;
	b=KSYTghCWtaUFOlvsJi0+Pfmzh1p2rtz/9nO7n39VPCVJ4PVLW37kRZchqkadWM30wjBI
	 qpM0bGqBp/1mXkP3dKh8+wa8snu8aiizaTey4MB3LPaM3BujfThEG6TRpmHjSWbrb8T01
	 wWJY6X/B6pyANCkqRGMiDXzrUvJl/L5UczIrBXqVcDw4UdNj9aQRUSnfNpjM+hRzt7fBD
	 Gav6LuZdy8Cf5OJB1p0QUCs51n294U/n2xWdaVyNx+8hKr7i49SrGIQDAU7jRfyeFqb51
	 sx34ckBwhjV8fbPjVjoLFmfHy4pxToIQx6eZjzUfYhVu4ScvmsDsdOCN+fxDVtue2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486000;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9bvrOBCamqdDNIfQShHZTG2zOddBkb9oEQqDZHtVGXM=;
	b=zRTlkhoei/Vqu7JY2jFcdZNUZPVvl/3RwOt/YmhC+IvCJalGjaZ1CvNIziBnJB+R+/h4
	 tI9ikPQdx4jbuASOWd6FNS/G+cOvUZCIompUU9ef71loAH31utU6yKUWiJTzEPx42muWP
	 6OmEAGiSlCxw/uKQF7De9xT1ZK6qtBvNrkg00qq3aCG4ppIn+CyqhPaMJJMaX0siIgj48
	 19NeS7GPFBwAKmWYFIyIxPdvFAdVs8rAYyIim/03J7chM/Cm/jIQSXYXUIg9Rwm/9CHz/
	 bvtOzrI/Imse+lRjs8Nj423gl9JcE3BXgPMPjj85sJYAZ5KtiRqiSz5TU5YFpVkS2/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKhusl+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950A2606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKhusl+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7681F000DC;
	Mon, 28 Dec 2026 19:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486000;
	bh=9bvrOBCamqdDNIfQShHZTG2zOddBkb9oEQqDZHtVGXM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eKhusl+o6hCH++3o0pM9lRK+eiEB9lr1gcf1580rnTF89jp6c2+1yjydNNitGRMHl
	 YXmW79Xh79uLDTwXBx8k3wSOzGt9eK1vrenzDv6v//OiiXCUblxY1UPy2TXOaIE/99
	 k3FDjhR4hIlYuvpYpPbTFvr+HDO0tg6dCkj+ZpbV0yvdn/iYaYCNsXui4woYp7ShND
	 hNzke0qAB4dzq2M/5auBPXhINbO25kUZRRNrSZ5rwfL9EB+or+nk+x+TgU4qXP3KNm
	 ZAzlkWya93mI6p6rqZIW4yZIz7KshNWQgdkVn8MumJ/sG7h4FhUjZpAC/9xa6GYj2W
	 Ysjdq+hUyJUlA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:59 +0100
Subject: [PATCH mptcp-net v4 17/19] mptcp: pm: reset MPC endpoint ID on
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-17-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2375; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=nnlrt4NTURIjaZLuaQzHRqflKRufzMlwrFDIyAF1zCg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt9NqckzPfyAxVzbPX25dOlF7Yq3s6/Vix6uY/h5W
 Dpi2/MlHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABPZfZnhn8XxrTuEjr2+cYnF
 htWMv2Hd2mWq7HdWPvI/cuTOme0S1W2MDM+Tdk2VeNLJnqh9PfKjqF60/zTn4NyajN4ZexhEXgQ
 UsQMA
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

Note (Clashiko): an endpoint added while the socket is being
disconnected could set this ID again, or mark the one of the initial
subflow as already looked up, for the next connection. This is not new,
and fixed by a patch from another series: "mptcp: pm: kernel: no cmd
after a disconnect".
---
 net/mptcp/pm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 6507a0898ef2..23c0adbf711b 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1224,6 +1224,7 @@ void mptcp_pm_data_reset(struct mptcp_sock *msk)
 	pm->rm_list_tx.nr = 0;
 	pm->rm_list_rx.nr = 0;
 	WRITE_ONCE(pm->pm_type, pm_type);
+	msk->mpc_endpoint_id = 0;
 
 	rcu_read_lock();
 	mptcp_pm_ops_init(msk, pm_name);

-- 
2.55.0


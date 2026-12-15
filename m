Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353261;
	b=Jc9NiAOhj81iBcuHRxJ0VXuk+r6s7Lm7Wl7yzSZ4crRFYMmT40txtepWxlfxDBY3yl28
	 Ye18/2n8cMxegWpgxal0OHfL8n0XUB4JIf61E3uXXE6HGLoYLpel2b7aLZUlHF35W33xH
	 EoTT7UrsFROl1zrLfoQ3rwxw08+gFMVoiZsCigVvf+TC6FHmu9cAcm1BXEc1d7tn8i2E2
	 9IDo70xCPksZqplTcmRkvjXm6Q37iKNaiRpJ7B8q9Vo0HXjxw7DrMJe9ORiGNRR1OW6WW
	 dSJ67WPjZxWFQFXNJpvYx9TCN1nZLnLUAiWIvxHJmDHGOAkm6jjL6cjMUG87MhUp2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353261;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=G5vItEJBuckCXVtCt2o3ecl9GSH+rTT9bDalHT5cM2Q=;
	b=iSfSG96J8CvarBjgTaRR+2Pq4cV2l1F44F1tLDEGoCLlwp2V3itNDiEJfbef14dpDOv8
	 YUiAB2iRqiR5Hn2P2EoOl/1tPIcRfH5X7Jv8BSPCpPQGXmtnhLaPwPJaGqLSgmMjC9sOi
	 jyIQWVRvf9psRWsbTNe6S4YJ+gOiPx0Kr1UNN/1PraVybugC3E1RQ8ZEd4s+wKWDATVDd
	 PRfOSCCMiUabyzNz5CCsIOha/1dlbAkJCsD/aEjnAg0PJRMbSADTYIcwh5bzryUmb5doR
	 5GmT2GKXXo95lqOYFWdsht1irGyx5F+xWVhO4k5PmSU+50bLmWpfgL9ggyppITuxNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdiByD8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A694B606A31F;
	Tue, 15 Dec 2026 16:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdiByD8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D75C1F00936;
	Tue, 15 Dec 2026 16:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353261;
	bh=G5vItEJBuckCXVtCt2o3ecl9GSH+rTT9bDalHT5cM2Q=;
	h=From:Subject:Date:To:Cc;
	b=QdiByD8xa2TtxjW9Ja9acOEe+E/6XQwx1o0+6HKOnn85wsHnoBZgpydrDRxFm+Oyz
	 IlnaB/TE3Cp4QE05vTy64VQe/m8RFJBto8JQE09yGJnlLu5+bxLar6BsQ7NEjuxZ/d
	 Wc/ERJYbBeBcNkYQtulmEWI62zwpEYD3UtE1OYYhDnjF8K9xRgJ29VLdvXdXaYlt4l
	 FB8U+Ryf87Yp4JhfAEgF/nZxDU3UMHj/uN7TJ47UbeM2HZz8t8oym8mc+WxhuG0LtX
	 /SwJ/ASnJbi3BSFHvCMCuFjmz90EkWGF7yVCi73lJqrNplNYz0QRRXvK/nv5KFrhgi
	 8kj4Zwg84Vscg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net 0/9] mptcp: misc fixes for v7.5-rc0
Date: Tue, 15 Dec 2026 17:47:05 +0100
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2UBb3Vb8FdmDxmyLsFqaKsLYv
 xvd47ncc1ZQLsIK52aFwm9ReSYDf2iA5muaGOVuDMGFzgffYuKKS66UcRElHOXDij22WMjh6Ug
 +0hjJxQ4skQv/D1a4gJkw7KO+bg+m+gvDtn0BIZmH14UAAAA=
X-Change-ID: 20261215-net-mptcp-misc-fixes-7-5-rc0-43c18cf8c086
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>, Kyuwon Cho <kyuwoncho18@gmail.com>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2369; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TYUjMdk8Vio+oajg9tE+Hs8pXmyHzdW20IO3YC2AnDA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV85UvpCYaTmq4mGVs+ahnietLC868H+uURM7nbC78W
 t79ntG0o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIbBRgZGqKlmHZHiyuUf76p
 Z8IpFX97h/lC50Oyi/d+ur3rxHrpFEaG3dafcsKf6W06I/puyhuGjQqs0v/18w4sdJ8QYPc1dLI
 BJwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some unrelated fixes:

- Patch 1: avoid reading past truncated MPTCP options. A fix for v5.6.

- Patch 2: process a DATA_FIN received with old data: it might never be
  acked, and the reader never get the EOF. A fix for v5.9.

- Patch 3: force the charge for the first skb of an idle subflow, not to
  leave data unsent above the memory limit. A fix for v5.11.

- Patch 4: set SEND_SHUTDOWN when a subflow error closes the connection:
  a sender could stay blocked forever. A fix for v5.12.

- Patch 5: keep room for the infinite mapping after a fallback, not to
  stall the connection after an MP_FAIL. A fix for v5.19.

- Patch 6: let TCP send the data of an orphan after a fallback, instead
  of resetting it after the close timeout. A fix for v6.1.

- Patch 7: fix SIOCINQ reporting INT_MAX while the data from a TFO SYN
  is queued, also affecting the rcvbuf autotuning. A fix for v6.2.

- Patch 8: count port-based endpoint listeners as in use, and avoid a
  warning. A fix for a fix introduced in v6.4 and backported to v6.1.

- Patch 9: continue the last mapping after a fallback, not to stall
  after a probe or a reinjection. A fix for v6.19, backported to v6.6.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Chris Mason (2):
      mptcp: force the charge for the first skb of a subflow
      mptcp: continue the last mapping after a fallback

Geliang Tang (1):
      mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint

Matthieu Baerts (NGI0) (6):
      mptcp: options: avoid reading past short options
      mptcp: process a DATA_FIN received with old data
      mptcp: set SEND_SHUTDOWN on close by an sf error
      mptcp: keep room for infinite map after fallback
      mptcp: let TCP send orphan data after fallback
      mptcp: pm: kernel: count endpoint listeners as sockets in use

 net/mptcp/options.c   | 16 ++++++++++---
 net/mptcp/pm_kernel.c |  9 ++++++-
 net/mptcp/protocol.c  | 65 +++++++++++++++++++++++++++++++++++++++++----------
 net/mptcp/protocol.h  |  9 ++++++-
 net/mptcp/subflow.c   | 32 +++++++++++++++++++------
 5 files changed, 107 insertions(+), 24 deletions(-)
---
base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
change-id: 20261215-net-mptcp-misc-fixes-7-5-rc0-43c18cf8c086

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>


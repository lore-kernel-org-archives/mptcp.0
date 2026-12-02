Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247111;
	b=NuP5gJoPXaLtMIwSx6pvE8E5H+3VWXpOjmKCGA5kqCmJuEyTxlmwEuo3dYfMdaVirtWC
	 yeGp2/YqBLi+nTRkCEb+reUBNbJ9LsYVR9/PUKS5iMd2oA+HETBA2hNOu9y4rNJJZfD4p
	 48a+ZQZFdkicZkZhxdgXT6AKvlLv4gqe9FqBNsjL/X4WzCppn/0OiI87Wt6QnkkxF7GZp
	 nAQKf1PTOspdNsI7zU5QIfjJ9g94gVqRgfruER3SiLwYRS1Xo1Esn6q8mLgsZ0rceYWFp
	 HLTBNcRMQpSFx17PtqoFr6Lt/d63en/FjE0W+BMcu7zBDdwAWC+HLmnd/yUZKZrratA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247111;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LHGf1YtWqSxnYeVlPrwslwDSJAY2b0GUin3zJ9Tuvgw=;
	b=u/nlQGRmFcCSfMdV2CgzIcY/gHXN5Wnm0ZLI2Gu6K51k4vIB/sQFIHT4qfw90wi+o/dt
	 okTykYoJmHB0dAPgeF1MS10dfPBpCsrbMunECanyV0oe1mnoHZ+PQJNM4NQKOtlTKbe+0
	 qBZQhCrFEikoQ0oPp14zjysBYgs35GZmFX/mH6jqVPraGnC8nyvv4nH3vowV+Vbg/UAsB
	 W1n9D2dTO/XKaxzMMEYfkm58PUA3gsPcZZIR8XSIu0469R/TKYSS24P/8oZKz6esq4KZd
	 YmlFg/STXeEME//HrxVfjg+qzjyCms2Q2A0yXveroWIf+06f1foMtHzUyAJwyy7KubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIXthlhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2BE606A322;
	Wed,  2 Dec 2026 21:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIXthlhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD09B1F000C1;
	Wed,  2 Dec 2026 21:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247110;
	bh=LHGf1YtWqSxnYeVlPrwslwDSJAY2b0GUin3zJ9Tuvgw=;
	h=From:Subject:Date:To:Cc;
	b=oIXthlhD5Pj4N966A+/LwSXoTK8buLh3kyH3bL5i4YGdhp2XSFbJNOwRlfOT5HBm0
	 vCMovdhjwdLVvZbbKiUah3Dw93Isp+LFv9B9mkD1RwTcZ2uMF3KKkAgj/jjZqRkFiW
	 66zQAB12W0pC3vWhglqxAaHS1imqtRblZoC6jOCSGCvFQVZ0gceo4C9Tv7zLxZZ242
	 MloZCmQOMSlURpi3tLVOolXUHIXR2rGBgZFXR9zf9YbzVNptH/jmo8PdUnNwqi+C/R
	 pVU3EexqkVNEqD48BBOYB6h13E1meMmUhNAak44uW91tW9QkmcnjO0MGJ0GYiB7d+l
	 nars4NQgKVejQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net 0/9] mptcp: misc fixes for v7.4-rc7
Date: Wed, 02 Dec 2026 22:29:30 +0100
Message-Id: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCQBBDf6Xk7EC7Vhf9FelBp1Mdoeuys4pQ+
 u+OmkMgIXkLTIqK4dgsKPJS00fy0G0a8O2crkI6ekZow75zoySV5lw506zGNOlbjCL1VDjS6No
 d2tDHaQtH5CK/gRNO8CeGf2nPy124fsFY1w+YLOcohQAAAA==
X-Change-ID: 20261202-net-mptcp-misc-fixes-7-4-rc7-dddd590247f3
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Yiming Qian <yimingqian591@gmail.com>, Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1795; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=5la+WyyFkGIgD73f6ALKZIlJjQ/TDKYf27p0rrIbWKQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF+qwPPSyQUrUK2MVt98rr2uJnv1wZxJeGryt5Oe+No
 fuXo9/XdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkkh/Df88NF362Vx/LMVuU
 sctxJeeawpd275ZmlK2XiPr35D/3TUaG/2npetY9th23T+xO8I2LC301v9RG+KnKmiU12rNDbIU
 /MAIA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some unrelated fixes:

- Patch 1: avoid a warning when removing MPTCP endpoints in a specific
  case. A fix for a fix introduced in v6.18 and backported to v5.15.

- Patches 2-5: do not reset an orphan while it can still send its data,
  also after a fallback, but limit it with a closed window, and count it
  as TCP does, so that tcp_max_orphans limits it too. Also return EOF
  after a DATA_FIN followed by a reset, as TCP does. Fixes for v5.11.

- Patch 6: wake up the senders blocked when the connection is closed
  without subflows. Fix for another fix introduced in v6.6 and targeting
  v5.11.

- Patches 7-9: reclaim the forward memory after coalescing skbs, and
  do not overcharge the memcg at accept(). Fixes for v6.19.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Chris Mason (3):
      mptcp: reclaim forward memory after coalescing skbs
      mptcp: don't charge a shared page twice at accept()
      mptcp: don't charge the backlog twice at accept()

Matthieu Baerts (NGI0) (6):
      mptcp: pm: kernel: c-flag: keep local_addr_used in sync
      mptcp: keep an orphan while it can send its data
      mptcp: limit an orphan probing a zero window
      mptcp: count orphans as TCP does
      mptcp: return EOF after a DATA_FIN, as TCP does
      mptcp: wake up blocked senders when no sf left

 net/mptcp/pm_kernel.c |   8 ++-
 net/mptcp/protocol.c  | 176 +++++++++++++++++++++++++++++++++++++++-----------
 net/mptcp/protocol.h  |   2 +-
 net/mptcp/subflow.c   |   7 +-
 4 files changed, 148 insertions(+), 45 deletions(-)
---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261202-net-mptcp-misc-fixes-7-4-rc7-dddd590247f3

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019971;
	b=2u9u2+Blqk8xjeDZ5490dfoL9/puhJ8pQb0zeeyB5+PO0FcLRbtsZW0URODpkPzuA1da
	 d95wgRiwl/dTLn4B2oevzJCo0UBB3X64as+cWF+TEler6oJFNcGfsxDXnekFhqNKc3RzL
	 nwvTZamelZuU5Fu2MFxD4ne5Znw7ug3TRZ/dLKUKlTV52DQfcGyKWonwuy73JTWg7DI6a
	 /oA+ckI8IILTs+qrtRRGFMpBChm47yfEs7tTBow9NdTuTO67uEsgKMWdyse++zzComaVJ
	 OPlLOZw5RJNQ1UEkTELWS864IEHnVCFY4byfPUocOtUwLa/puECY7hGd8CC7T7/DI+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uvx3V+cYsj7D8+s+WhqvTp6ybQYMgrjTwhE4XEmfor8=;
	b=TMsovLM7S4TcVuHKo624ZI80IFE58MOpfMLS9/pWzY05Wf/YmntJXDJvmmOm0edYyZtJ
	 XhjVzhVhxBvSmVY9Fvfw+4Sw/FicSqjaNxdn6GdB58m6Uw/yloOr8W7/bNgd/ng7rZ2M4
	 ToMG25Q+hXJCk6b10M86Dw5kPwbMowOY+23GJ1JWnITHhLROfHF15YayJENNbEkzquOie
	 N0H1H72D1oBlvjfuSmoOSOSRT2q7nKUUlu+5YqQdf0+Rd060Pu2Od54nT5aO9jCHiRGyl
	 xBb4akwsg0aU9ZCtuKB1XO3BLqFIcKwMJhu+rcxpWpfCI1f+xiYEAY6eAuNnrclQQJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XfeSr/CP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD4C606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfeSr/CP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99D91F00896;
	Mon, 30 Nov 2026 06:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019971;
	bh=Uvx3V+cYsj7D8+s+WhqvTp6ybQYMgrjTwhE4XEmfor8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XfeSr/CPq4pEMCsq1uHArYprmdPZYJnkGrhuDM2/5J+yPlOgQH1BJ++pDZJ163YnW
	 +pba6XOPz1eNVDQoOsIlPKgnlKJERtj8DL8Uaw+pkbm9WLfRUA/B79Q7M7t5EL/j9G
	 gvfN7RN6ePmO2EctAsPZzmH8mMQgVZ8ZJ7dx1cBhW0PT+ZcFOJ6/BRX3r5oAN57qMD
	 mkSk0/Xrbw9i4ZRLjFPgmonLvgbtv49M7Lh2XzUmRV69QzDyu++vE/9ZpO9vjKYP6E
	 u2SZBJ1iyqxwpgzXd218pjF/cVLCP0I3SRg/vWVMhaod18C9bQTAl2sdZ4ANnedThN
	 SBYxrF4odnObQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Cc: Geliang Tang <tanggeliang@kylinos.cn>
Subject: [PATCH mptcp-next v12 5/7] Documentation: msg_zerocopy: add MPTCP support
Date: Mon, 30 Nov 2026 14:25:52 +0800
Message-ID: <9211b5530d9dcedf2307274f01d56b21eb98e2fd.1796019473.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796019473.git.tanggeliang@kylinos.cn>
References: <cover.1796019473.git.tanggeliang@kylinos.cn>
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

Update the MSG_ZEROCOPY documentation to list MPTCP as one of the
protocols that support this feature, alongside TCP, UDP and VSOCK.
Also mention MPTCP in the notification error queue and Loopback
sections.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/msg_zerocopy.rst b/Documentation/networking/msg_zerocopy.rst
index 78fb70e748b7..a06055f1243a 100644
--- a/Documentation/networking/msg_zerocopy.rst
+++ b/Documentation/networking/msg_zerocopy.rst
@@ -7,8 +7,8 @@ Intro
 =====
 
 The MSG_ZEROCOPY flag enables copy avoidance for socket send calls.
-The feature is currently implemented for TCP, UDP and VSOCK (with
-virtio transport) sockets.
+The feature is currently implemented for TCP, MPTCP, UDP and VSOCK
+(with virtio transport) sockets.
 
 
 Opportunity and Caveats
@@ -175,7 +175,7 @@ read_notification() call in the previous snippet. A notification
 is encoded in the standard error format, sock_extended_err.
 
 The level and type fields in the control data are protocol family
-specific, IP_RECVERR or IPV6_RECVERR (for TCP or UDP socket).
+specific, IP_RECVERR or IPV6_RECVERR (for TCP, MPTCP or UDP socket).
 For VSOCK socket, cmsg_level will be SOL_VSOCK and cmsg_type will be
 VSOCK_RECVERR.
 
@@ -238,7 +238,7 @@ Implementation
 Loopback
 --------
 
-For TCP and UDP:
+For TCP, MPTCP and UDP:
 Data sent to local sockets can be queued indefinitely if the receive
 process does not read its socket. Unbound notification latency is not
 acceptable. For this reason all packets generated with MSG_ZEROCOPY
-- 
2.55.0


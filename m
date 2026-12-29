Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584695;
	b=BZQD1Dixqqlg6Y4TbP3AfT19jtZPSNUSCGxgDxud8Dc6PJF4v/pxmK+Qw1w37hv1jaQm
	 oIcnypDQG4fPCTGAHaY+nwUUTCG7AlP2gdaawyT8XogENdussQKY6p0Y7SD+Dm8w2p9GW
	 b+sQ3nNFL+pd49gC5V5ZuLvqV3WaZac/zVmNcsIWLV4Df5zfoat5ov8jC29uWt658EozL
	 b7c1oWrG3u3Xtkp8gcjbnPLZccAaJ2vhfAgwAK8PGi7NgMwcKghXOO/9vgFrG0ozTxzb/
	 mubP8OJWNWXatM8sJFG9q+Kdcz4JbysvDAIaezXtV3BZJeJ9LO+Lka8tK9xczalqx7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584695;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hUD2sboXxSVV7HiElUKOQmnptkNIWX+A9zBXcPKVPkQ=;
	b=i4pZ4bEuuk4/Yp4VQY5Fn9dJETauvJUcGbonR2GXlIgFzcFp9Dz+hKDHL//6Vpqmtvdp
	 4H/Pky+ubanGi+/ZmXO7MAVCH5U4dNJ2PPtbuksfg+/KctUbjAvBkkuY+RgRqIgfczPxk
	 pZZoxNezF7gXIYNBW7CkZx3TOUIDj9NVJgPgZvO+JIRoObJV7oDogbwZQSC3BBZcbYVXQ
	 x7Zis0cJkz3HTySq6nMew2awL+XI0yjNJjPFi5Csd5RVIYOj85x1QnRjIA9FTtrtR+XMa
	 QdHea31B8OVmn8FZHH0CxISD9V1sCEl58RJiBaAhwZdn7ufFX4+jUCCmaM8e2IhwCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMz3Sa8I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B886606A31F;
	Tue, 29 Dec 2026 22:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMz3Sa8I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83CC11F000DA;
	Tue, 29 Dec 2026 22:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584695;
	bh=hUD2sboXxSVV7HiElUKOQmnptkNIWX+A9zBXcPKVPkQ=;
	h=From:Subject:Date:To:Cc;
	b=jMz3Sa8I4VYHyOzJa8Es4oWW0EsCt4bplxmJlSLpAPjmdKCf+zBtk5rO87FP8+wjL
	 Ij7TARNX5pwXubBgQA9mO3kIjjQK+4tZuGZXbiGdKcx/0gxPy8LisGqjz1WfMe3TYn
	 hQIH7CpiBhQsigiVg8GWB06Laboq6u2Qx3rvuDPH1sEKpzrz4gDdGOG9ecChwuIB4H
	 vbSprhX5rWiAuK/izhHT0zJQmPhWRle56XqL4Y0G6uKvUri5h4gp8mH29MjLqDiyjn
	 yf72dopUv3TiRAyiCfyrblkTvtvsc/3SfuBjgTO1Dri574PtGrkAz6d+BTNNKkC5eJ
	 4Qp7hI63JmBag==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net 0/4] tcp: fix crashes when cloning a listener
Date: Tue, 29 Dec 2026 23:51:03 +0100
Message-Id: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAFc5NGsC/yWMwQqDMBAFf0XeuQu6WNH+SulB42q3SBqyUQTx3
 5u2xxmYOWASVQy34kCUTU3fPkN1KeCevZ+FdMwMLrmpmDvykii5QOsSaFFL4iVSy1N/bbtyrAd
 GTkOUSfff9o5c4PGXtg4vcek7xHl+AMW6f259AAAA
X-Change-ID: 20261229-net-tcp-ulp-listener-82fa5890d4b2
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Steffen Klassert <steffen.klassert@secunet.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Sabrina Dubroca <sd@queasysnail.net>, Yonghong Song <yhs@fb.com>, 
 Andrii Nakryiko <andriin@fb.com>, Martin KaFai Lau <kafai@fb.com>, 
 Alexei Starovoitov <ast@kernel.org>, bpf@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1708; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2f0eKphrtrZSdnccg8AlIhpOjA3siSJePrdjp5tpIEg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNLHMdHrydY/XKhInzJdfl7eyruN7VfXFJqN/erlfXJ
 CR0O6m0o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCLP1zMyvPMNk1CRFMrbvtLK
 6X3GxuJfxxfoR67c9XiaiHB1rOsuboZ/RuK79vPOdSsLWzOpjXdf1yZ1tjWnmLekNoi+mKbf/iu
 eDwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A listener is cloned without its lock when accepting a connection: its
ULP, or its congestion control, can be modified during the copy.

- Patch 1: do not release the MPTCP context of the listener twice, when
  its ULP has just been released. A fix for v5.7.

- Patch 2: do not use a pointer to the ULP ops cleared in the middle of
  the copy, when closing an MPTCP listener. A fix for v5.6.

- Patch 3: refuse espintcp on a former listener: it might still be being
  cloned, which this ULP doesn't support. A fix for v5.6.

- Patch 4: similar to patch 2, but for the congestion control ops, when
  switching from or to a BPF one. A fix for v5.6.

I initially wrote Patch 2 because I found this issue while validating
a229aea7c95a ("mptcp: diag: do not dump a released subflow context"),
but then Sashiko/Clashiko found other existing and related issues that
seemed valid to me, so here are the suggested fixes.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Matthieu Baerts (NGI0) (4):
      mptcp: don't release the listener's context twice
      tcp: ulp: fix torn ops when cloning a listener
      tcp: ulp: deny espintcp on a former listener
      tcp: fix torn CC ops when cloning a listener

 net/ipv4/inet_connection_sock.c |  6 ++++++
 net/ipv4/tcp_ulp.c              |  7 +++++--
 net/mptcp/subflow.c             | 16 +++++++++++++++-
 3 files changed, 26 insertions(+), 3 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git main
change-id: 20261229-net-tcp-ulp-listener-82fa5890d4b2

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>


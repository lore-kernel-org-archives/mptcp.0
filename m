Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455464;
	b=py52K8MwlDZ5kaLIV9+IYBCyC2ZpTPZdEIfLony+4Kryy12VqpG81aXkpWBFvtzGggoa
	 kB8WI7v7YKihLOK5Dz8oBmfBd/xLmQlmZa2p5PdypXtH7yk3MVqZ31b/z0RpH+TaE2ILd
	 noDGvG5kpfH6BbwUiLVAZvGm/UpHMTdzLHRGlD4daFD4uJU9lin6aRL/7farYLNz5HWDQ
	 Vup9prUR/hwqxK1q9++Q7VHH0pgX0UHsrOzhbjWspx1Ixin9gTeroM0CKnC0azEck4ofU
	 JOCY4+w6jedhwCCEEc37NwJ9iIdoxRD2hD94P8Jkn13Pr7yzSvwTuD8Ln0pc347E/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455464;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jPJcnof/3vIPSJzUTUKRa07BlIni/w4rcl4v5KCxlIc=;
	b=aXcJffUmQXj+TJvx0NvkoxAWrA2Wn1lYcp/D2YvHPx1dRgpmWPFdXIO3CIl6YkQMNhsD
	 sBbbQwvG9bJFoZIf9Yb8+ZgngvooyTghV3E+KnJZmPE+3Km2fcv8MCHaRsA5ygmUMD0SP
	 rYkGlLKnqpMqdHtjfZKwnWR6Rw2dJJxFeT1KN3biugladQ9oT3FPpREnT500cwwxn6XTB
	 7qCw1Yz+qdEZ53yoP8WqSBTEVssfyXi/F0i0byfGpvGGY/k7bB657bn2u3UEQbuOsqKgI
	 oa8rThFVQ5hA4Yd+A0+mMUBh4O7AXtjRdGW3LEA99tpGHh+IKx78syq69O3aAozaE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Bw2kF2vs;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0CE606A698;
	Mon, 28 Dec 2026 10:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0CE606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Bw2kF2vs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=jPJcnof/3vIPSJzUTUKRa07BlIni/w4rcl4v5KCxlIc=; b=Bw2kF2vsRv7S
	xF/cnWVurJjmuZqmBd4zxysFP7b7/WuXRLwKFEwcEt7srS2MCvZGX7KwBRNOL73A94F9df0z3CgIU
	TtBwWJdkFUtoujYQtcG+DmUpDQgyDLLV14MgEf0EriUAiQFrGM8Rq+6+3FS0gCrwPLcPxrPZiNr0U
	K+THNZ3rU9tv4SbO3ydKQqmQtRU6HSTyZLuozrqOBWAOi1t39QeWPn3aE7xDoeEJGsElNtERayjSO
	WukvV0Av/KWs46nL/Q84CtOR2nVW2iTgPmohe3OBnS9Y1gT5yZDktFX8UCI+aye1V312EnoPjEj0d
	A1wIhzItYwt76mQcAKLawg==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi8Pm-00CIgr-12;
	Mon, 28 Dec 2026 11:57:29 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next] selftests: mptcp: turn forwarding off in the test namespaces
Date: Mon, 28 Dec 2026 12:56:04 +0200
Message-ID: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.56.1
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

A new namespace inherits net.ipv4.ip_forward from the host. On a host
that routes, "invalid address, ADD_ADDR timeout" in mptcp_join.sh then
counts 0 JOINs where it wants 1. The SYN to the unreachable address the
server announces draws an ICMP error instead of being dropped, so each
ADD_ADDR retransmission starts a subflow attempt that fails at once,
the unreachable address uses up both accepted slots, and the valid
address announced after it never gets a subflow.

Turn IPv4 and IPv6 forwarding off when the namespaces are set up. IPv6
forwarding is inherited only with net.core.devconf_inherit_init_net
set to 1 or 3, but clearing it costs nothing. mptcp_connect.sh and
simult_flows.sh, which need a router, turn both on again where they
need them.
---
 tools/testing/selftests/net/mptcp/mptcp_lib.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_lib.sh b/tools/testing/selftests/net/mptcp/mptcp_lib.sh
index e1c8c6fd8820..b80ebe95bf79 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_lib.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_lib.sh
@@ -558,6 +558,9 @@ mptcp_lib_ns_init() {
 	local netns
 	for netns in "${@}"; do
 		ip netns exec "${!netns}" sysctl -q net.mptcp.enabled=1
+		# A new netns inherits ip_forward from the host
+		ip netns exec "${!netns}" sysctl -q net.ipv4.ip_forward=0
+		ip netns exec "${!netns}" sysctl -q net.ipv6.conf.all.forwarding=0
 	done
 }
 
-- 
2.56.1


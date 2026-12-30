Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621962;
	b=brcGBnBVnGx0FOqVdvj9h1gOf+liQFUQZks5nxoBd74l7JEfs/jb5tMNuNCY7zFKzsvm
	 wBpArDLGe7vAa2QvWU0mrreuUcg4+eZwyYaslB/1W8lOyeIcVaAJencJtCICbPd+fKmWx
	 o0wAkIDXtiZrIo6j9RplE8lc9tTmI6TXS+8GNPxZQFB434SesIsGI9KVln5ydsjWyGwSR
	 3DzdOwFQWXDCgG1tfmlYEU2DTG9lWajsSsTmJO7RbGZKMtewBZP1n53+s/ig/83rytbLm
	 qS7PvqaQ4NPKkEi/oBZdvkkuG0+/c/Ea2x03bwzCg6/Qdq2t6x6mPrgVmemgXUO+QcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621962;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QexE6g3JetBiZjtUExs4zk+SZ2tMP+caswWlB5bfmw0=;
	b=k5+uvE9KPkJoirxevj5Bg6m4PHC43ouh9glQqeXYPXanUu8cslEvnkI9ZyClQ7/80ByM
	 bYEylWd4ZjCg9RdaHdNmd+Q+X32NyLiOZQGdtJV6ty+aLu6khRzgAzaX1s9ojBKF1v+z9
	 vt5V66cWd5STD0nnRQnr66FWTk8cyc0b1rsdB8SnsP3p12IcVtwAcUPS29gh+yO074S9Q
	 avpW9VUxjrL+cFQR6+6cAAjmY/XpRfu8XFnFpPH31SEI7wNW/Qy7CT+EsxBRx65dSV/vo
	 8uBsHzcXfHJkyQL+7Tq69mKED7e43zzEK/tfmWul+eurT5Jq43zegCjTb704Hhu38zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq2jVLvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBB7606A689
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq2jVLvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B191F008B5;
	Wed, 30 Dec 2026 09:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621962;
	bh=QexE6g3JetBiZjtUExs4zk+SZ2tMP+caswWlB5bfmw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eq2jVLvQJUpnMp2T41nUlNUd/UpSJR0dBFd1Gsee74ZgZ3bmvbYyr9jK0WGrd2I/M
	 gtHK/sOOExbcgyqEET7qq6A8I0pjdhPh/N1rX25ZPhy4diF2PjH5pJ0O/KO1Y0gP0y
	 glAaSGBHd2Ny2zOy/wJzOy0W0QzjpzFcJF9uq72gZ+fni2hHQ6BRVTMpnIBbrEAaXV
	 M2WUCMbVrwd+KWViSzVy4m+oxqZMB9qi4g/lleAntEQWDAX+T1tv22UHDyKKKB6sIb
	 wKd/1SC/oo7outHWh3PdpUcQZLJGAYK143o5+cIvU3p+8Qps0hCV/weKler0QOuBN2
	 r8SXt8kD/bP9w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:22 +0100
Subject: [PATCH mptcp-next mptcp-net v2 7/8] mptcp: csum: send the DATA_FIN
 after a rtx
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-7-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1599; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=A6ovLSiLktvp9s+LHZx3YgLL1IPyV77hId5nRtOTg48=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTjOGTwn64jXxiLngQhXD1xY3g1dnHZ7FK7q37Npf0
 3dbA1c1d5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExENoXhfz5H7i2/1DYZNkWR
 Z1uvxy5+8eMaq6Eev63exgsWB85OdGNkOMSuv+VRjcmsAzuf3HLUUbW6zjX5ZxLL4m9mGbl9fNe
 beQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With checksums, an MPTCP-level retransmission can also send the last
pending data. If the application has already closed its side, the
DATA_FIN was waiting for that, but it was then only sent at the next
timeout: the peer has to wait for it to see the end of the connection.

As done after a push, send the DATA_FIN when nothing else is pending.

This issue has been found by an AI code review agent (Sashiko), and
reproduced with a new Packetdrill test:

  dss_csum_retrans_data_fin_server.pkt:43: error handling packet: timing error: expected outbound packet in relative time range +0.000000~+0.050000 sec but happened at +0.207914 sec

Fixes: d1918b36edca ("mptcp: fix retransmission loop when csum is enabled")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new, for an issue spotted by Sashiko and Clashiko.
---
 net/mptcp/protocol.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index eaa43515378e..b42d4721511f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3287,8 +3287,10 @@ static void __mptcp_retrans(struct sock *sk)
 		dfrag->already_sent = max_t(u16, dfrag->already_sent,
 					    retrans_seq - dfrag->data_seq);
 		if (dfrag == msk->first_pending &&
-		    dfrag->already_sent == dfrag->data_len)
+		    dfrag->already_sent == dfrag->data_len) {
 			msk->first_pending = mptcp_send_next(sk);
+			mptcp_check_send_data_fin(sk);
+		}
 
 		/* Attempt the next fragment only if the current one is
 		 * completely retransmitted.

-- 
2.55.0


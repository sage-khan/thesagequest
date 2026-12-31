# 9.5 Priorities, notification and metrics, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

There is more than one defensible answer for 1 and 2. This is one, with its reasons.

1. Functional impact medium, since the print shop's page, its one critical service, was down for its customers. Information impact none, as long as nothing shows data was seen, taken or changed; if the logs show a login that is not ours, it becomes a privacy breach. Recoverability regular, since the backup was checked and the shop's own people can restore it in a predictable time.
2. Moderate. The service was lost but kept to one machine, and nothing points to an intrusion into the network or to confidential data on the move. Signs of a stolen login would move it to high.
3. In the European Union, the GDPR asks the controller to tell the supervisory authority within 72 hours of becoming aware of a personal data breach, in Spain the Agencia Española de Protección de Datos. Elsewhere, look up the law that is in force today, not a bill, since several countries have had one under discussion for years. Name the article, the deadline and the authority, with the date you checked.
4. ```
   ID=IR-$(date -u +%Y%m%d)-01
   printf '%s %s %s\n' "$(date -u +%FT%TZ)" "$ID" 'opened: print shop page down' | tee -a ~/"$ID".txt
   printf '%s %s %s\n' "$(date -u +%FT%TZ)" "$ID" 'logs copied to the case folder and hashed' | tee -a ~/"$ID".txt
   printf '%s %s %s\n' "$(date -u +%FT%TZ)" "$ID" 'service restored from backup' | tee -a ~/"$ID".txt
   printf '%s %s %s\n' "$(date -u +%FT%TZ)" "$ID" 'owner informed' | tee -a ~/"$ID".txt
   ```

   Every line carries the time and the number, so the actions stay together even when notes from several people are merged.
